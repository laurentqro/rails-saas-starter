<script>
  import { useForm } from '@inertiajs/svelte'
  import { Button } from '$lib/components/ui/button'
  import { Input } from '$lib/components/ui/input'
  import { Label } from '$lib/components/ui/label'
  import { Card, CardContent, CardDescription, CardHeader, CardTitle } from '$lib/components/ui/card'
  import { Alert, AlertDescription } from '$lib/components/ui/alert'

  let { flash } = $props()

  const form = useForm({
    admin: {
      email: '',
      password: ''
    }
  })

  function handleSubmit() {
    $form.post('/admin/session', {
      preserveScroll: true
    })
  }
</script>

<div class="min-h-screen flex items-center justify-center bg-gray-900 px-4 py-12">
  <div class="w-full max-w-md">
    <Card>
      <CardHeader>
        <div class="mx-auto mb-4 flex h-12 w-12 items-center justify-center rounded-lg bg-blue-600">
          <span class="text-2xl font-bold text-white">A</span>
        </div>
        <CardTitle class="text-2xl font-bold text-center">Admin Portal</CardTitle>
        <CardDescription class="text-center">Sign in to access the admin panel</CardDescription>
      </CardHeader>
      <CardContent>
        {#if flash?.error}
          <Alert variant="destructive" class="mb-4">
            <AlertDescription>{flash.error}</AlertDescription>
          </Alert>
        {/if}

        <form onsubmit={(e) => { e.preventDefault(); handleSubmit(); }} class="space-y-4">
          <div class="space-y-2">
            <Label for="email">Email</Label>
            <Input
              id="email"
              type="email"
              bind:value={$form.admin.email}
              placeholder="admin@example.com"
              required
              disabled={$form.processing}
            />
            {#if $form.errors['admin.email']}
              <p class="text-sm text-red-600">{$form.errors['admin.email']}</p>
            {/if}
          </div>

          <div class="space-y-2">
            <Label for="password">Password</Label>
            <Input
              id="password"
              type="password"
              bind:value={$form.admin.password}
              placeholder="••••••••"
              required
              disabled={$form.processing}
            />
            {#if $form.errors['admin.password']}
              <p class="text-sm text-red-600">{$form.errors['admin.password']}</p>
            {/if}
          </div>

          <Button type="submit" class="w-full" disabled={$form.processing}>
            {$form.processing ? 'Signing in...' : 'Sign in'}
          </Button>
        </form>
      </CardContent>
    </Card>
  </div>
</div>
