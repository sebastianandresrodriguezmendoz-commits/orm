<script>
 import { onMount } from 'svelte';
 import { entidades, formatear } from '../services/entidades.js';

 let { clave } = $props();
 const entidad = $derived(entidades[clave]);

 let registros = $state([]); // filas de la tabla (GET)
 let relacionadas = $state({}); // listas para los <select> (ej. categorías)
 let cargando = $state(false);
 let error = $state('');
 let formVisible = $state(false);
 let editandoId = $state(null); // null = creando, número = editando
 let form = $state({});
 let errores = $state({});
 let toast = $state(null);

 function avisar(texto, esError = false) {
   toast = { texto, esError };
   setTimeout(() => (toast = null), 3000);
 }

 // READ: GET /recurso
 async function cargar() {
   cargando = true;
   error = '';
   try {
     registros = await entidad.api.listar();
     for (const rel of entidad.relaciones) {
       relacionadas[rel] = await entidades[rel].api.listar();
     }
   } catch (e) {
     error = e.message;
   } finally {
     cargando = false;
   }
 }

 function abrirNuevo() {
   editandoId = null;
   form = entidad.vacio();
   errores = {};
   formVisible = true;
 }

 function abrirEditar(registro) {
   editandoId = registro.id;
   form = entidad.desdeRegistro(registro);
   errores = {};
   formVisible = true;
 }

 // CREATE (POST) o UPDATE (PUT), según editandoId
 async function guardar(evento) {
   evento.preventDefault();
   const resultado = entidad.validar(form);
   errores = resultado.errores;
   if (!resultado.valido) return;
   const datos = entidad.limpiar(form);
   const creando = editandoId === null;
   try {
     if (creando) await entidad.api.crear(datos);
     else await entidad.api.actualizar(editandoId, datos);
     formVisible = false;
     avisar(creando ? 'Registro creado' : 'Registro actualizado');
     await cargar();
   } catch (e) {
     avisar(e.message, true);
   }
 }

 // DELETE: DELETE /recurso/<id>
 async function eliminar(registro) {
   if (!confirm(`¿Eliminar ${entidad.singular} #${registro.id}?`)) return;
   try {
     await entidad.api.eliminar(registro.id);
     avisar('Registro eliminado');
     await cargar();
   } catch (e) {
     avisar(e.message, true);
   }
 }

 onMount(cargar);
</script>

<section class="panel">
 <div class="panel-cab">
   <h2>{entidad.titulo}</h2>
   <button class="btn primario" onclick={abrirNuevo}>+ Agregar {entidad.singular}</button>
 </div>

 {#if error}<div class="aviso error">{error}</div>{/if}

 {#if cargando}
   <p class="cargando">Cargando…</p>
 {:else if registros.length}
   <table class="tabla">
     <thead>
       <tr>
         {#each entidad.columnas as c}<th>{c.titulo}</th>{/each}
         <th></th>
       </tr>
     </thead>
     <tbody>
       {#each registros as r (r.id)}
         <tr>
           {#each entidad.columnas as c}<td>{formatear(r[c.clave], c.formato)}</td>{/each}
           <td class="acciones">
             <button class="btn peq" onclick={() => abrirEditar(r)}>Editar</button>
             <button class="btn peq peligro" onclick={() => eliminar(r)}>Eliminar</button>
           </td>
         </tr>
       {/each}
     </tbody>
   </table>
 {:else if !error}
   <p class="vacio">No hay registros todavía.</p>
 {/if}
</section>

{#if formVisible}
 <!-- svelte-ignore a11y_click_events_have_key_events, a11y_no_static_element_interactions -->
 <div class="overlay" onclick={(e) => e.target === e.currentTarget && (formVisible = false)}>
   <form class="modal" onsubmit={guardar} novalidate>
     <h3>{editandoId === null ? 'Agregar' : 'Editar'} {entidad.singular}</h3>
     {#each entidad.campos as c (c.nombre)}
       <label class="campo" class:invalido={errores[c.nombre]}>
         <span>{c.etiqueta}</span>
         {#if c.tipo === 'textarea'}
           <textarea rows="3" bind:value={form[c.nombre]}></textarea>
         {:else if c.tipo === 'select'}
           <select bind:value={form[c.nombre]} disabled={c.soloCrear && editandoId !== null}>
             <option value="">— Seleccione —</option>
             {#each relacionadas[c.origen] || [] as o (o.id)}
               <option value={o.id}>{o[c.texto]}</option>
             {/each}
           </select>
         {:else if c.tipo === 'checkbox'}
           <input type="checkbox" bind:checked={form[c.nombre]} />
         {:else if c.tipo === 'number'}
           <input type="number" step={c.step} bind:value={form[c.nombre]} />
         {:else}
           <input type="text" bind:value={form[c.nombre]} />
         {/if}
         {#if errores[c.nombre]}<small>{errores[c.nombre]}</small>{/if}
       </label>
     {/each}
     <div class="modal-pie">
       <button type="button" class="btn" onclick={() => (formVisible = false)}>Cancelar</button>
       <button type="submit" class="btn primario">Guardar</button>
     </div>
   </form>
 </div>
{/if}

{#if toast}<div class="toast" class:error={toast.esError}>{toast.texto}</div>{/if}
