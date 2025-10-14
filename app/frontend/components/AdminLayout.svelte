<script>
  import AdminNav from './AdminNav.svelte'
  import { Alert, AlertDescription } from '$lib/components/ui/alert'

  let { flash, children } = $props()
</script>

<div class="min-h-screen bg-gray-50">
  <div class="bg-gray-900 text-white">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
      <div class="flex items-center justify-between h-16">
        <div class="flex items-center">
          <a href="/admin" class="flex items-center space-x-3">
            <div class="h-8 w-8 bg-blue-600 rounded-lg flex items-center justify-center">
              <span class="text-white font-bold text-lg">A</span>
            </div>
            <span class="text-xl font-bold">Admin Panel</span>
          </a>
        </div>
        <a href="/admin/session" data-method="delete" class="text-gray-300 hover:text-white text-sm">
          Sign out
        </a>
      </div>
    </div>
  </div>

  <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
    {#if flash?.notice}
      <Alert class="mb-6">
        <AlertDescription>{flash.notice}</AlertDescription>
      </Alert>
    {/if}

    {#if flash?.error}
      <Alert variant="destructive" class="mb-6">
        <AlertDescription>{flash.error}</AlertDescription>
      </Alert>
    {/if}

    <div class="grid grid-cols-1 lg:grid-cols-4 gap-6">
      <aside class="lg:col-span-1">
        <AdminNav />
      </aside>

      <main class="lg:col-span-3">
        {@render children()}
      </main>
    </div>
  </div>
</div>
