<script>
  import { Alert, AlertDescription } from '$lib/components/ui/alert'
  import { Button } from '$lib/components/ui/button'
  import { router } from '@inertiajs/svelte'

  function stopImpersonating() {
    router.delete('/admin/impersonations')
  }
</script>

<Alert class="rounded-none border-0 bg-yellow-50 border-b border-yellow-200">
  <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
    <div class="flex items-center justify-between py-2">
      <AlertDescription class="text-yellow-800 flex items-center">
        <svg class="w-5 h-5 mr-2" fill="currentColor" viewBox="0 0 20 20">
          <path fill-rule="evenodd" d="M8.257 3.099c.765-1.36 2.722-1.36 3.486 0l5.58 9.92c.75 1.334-.213 2.98-1.742 2.98H4.42c-1.53 0-2.493-1.646-1.743-2.98l5.58-9.92zM11 13a1 1 0 11-2 0 1 1 0 012 0zm-1-8a1 1 0 00-1 1v3a1 1 0 002 0V6a1 1 0 00-1-1z" clip-rule="evenodd" />
        </svg>
        <span class="font-medium">You are currently impersonating a user</span>
      </AlertDescription>
      <Button variant="outline" size="sm" on:click={stopImpersonating} class="bg-white">
        Stop Impersonating
      </Button>
    </div>
  </div>
</Alert>
