<script lang="ts">
	import './layout.css';

	const { children } = $props();
</script>

<div class="app-wrapper">
	{@render children()}
</div>
