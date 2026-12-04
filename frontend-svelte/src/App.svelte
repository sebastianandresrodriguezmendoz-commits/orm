<script>
 import CrudPage from './lib/CrudPage.svelte';
 import { entidades, listaEntidades } from './services/entidades.js';

 let actual = $state('productos');
</script>

<header class="topbar">
 <h1>Inventario · Svelte</h1>
 <nav class="tabs">
  {#each listaEntidades as clave}
    <button class="tab" class:activo={actual === clave} onclick={() => (actual = clave)}>
      {entidades[clave].titulo}
    </button>
  {/each}
 </nav>
</header>

<main>
 {#key actual}
   <CrudPage clave={actual} />
 {/key}
</main>
