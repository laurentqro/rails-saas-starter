<script>
  import { useForm } from '@inertiajs/svelte'
  import SettingsLayout from '../../components/SettingsLayout.svelte'
  import { Button } from '$lib/components/ui/button'
  import { Input } from '$lib/components/ui/input'
  import { Label } from '$lib/components/ui/label'

  let { user, account, impersonating } = $props()

  const form = useForm({
    user: {
      name: user.name || '',
      email: user.email
    }
  })

  function handleSubmit() {
    $form.patch(`/users/${user.id}`, {
      preserveScroll: true,
      onSuccess: () => {
        // Flash message will be handled by the server
      }
    })
  }
</script>

<SettingsLayout {user} {account} {impersonating}>
  {#snippet children()}
    <div class="px-4 py-5 sm:p-6">
      <h3 class="text-lg font-semibold text-gray-900 mb-6">Profile Settings</h3>

      <form onsubmit={(e) => { e.preventDefault(); handleSubmit(); }} class="space-y-6">
        <div class="space-y-2">
          <Label for="name">Name</Label>
          <Input
            id="name"
            type="text"
            bind:value={$form.user.name}
            placeholder="Your name"
            disabled={$form.processing}
          />
          {#if $form.errors['user.name']}
            <p class="text-sm text-red-600">{$form.errors['user.name']}</p>
          {/if}
        </div>

        <div class="space-y-2">
          <Label for="email">Email</Label>
          <Input
            id="email"
            type="email"
            bind:value={$form.user.email}
            placeholder="you@example.com"
            disabled={$form.processing}
          />
          {#if $form.errors['user.email']}
            <p class="text-sm text-red-600">{$form.errors['user.email']}</p>
          {/if}
          <p class="text-sm text-gray-500">We'll send a magic link to sign in with this email.</p>
        </div>

        <div class="flex justify-end">
          <Button type="submit" disabled={$form.processing}>
            {$form.processing ? 'Saving...' : 'Save changes'}
          </Button>
        </div>
      </form>
    </div>
  {/snippet}
</SettingsLayout>
