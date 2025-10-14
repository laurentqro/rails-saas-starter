<script>
  import { useForm } from '@inertiajs/svelte'
  import SettingsLayout from '../../components/SettingsLayout.svelte'
  import { Button } from '$lib/components/ui/button'
  import { Input } from '$lib/components/ui/input'
  import { Label } from '$lib/components/ui/label'
  import { Alert, AlertDescription } from '$lib/components/ui/alert'

  let { user, account, impersonating } = $props()

  const form = useForm({
    account: {
      name: account.name,
      subdomain: account.subdomain
    }
  })

  function handleSubmit() {
    $form.patch(`/accounts/${account.id}`, {
      preserveScroll: true,
      onSuccess: () => {
        // Flash message will be handled by the server
      }
    })
  }

  const canEditAccount = user.role === 'owner' || user.role === 'admin'
</script>

<SettingsLayout {user} {account} {impersonating}>
  {#snippet children()}
    <div class="px-4 py-5 sm:p-6">
      <h3 class="text-lg font-semibold text-gray-900 mb-6">Account Settings</h3>

      {#if !canEditAccount}
        <Alert class="mb-6">
          <AlertDescription>
            Only account owners and admins can edit account settings.
          </AlertDescription>
        </Alert>
      {/if}

      <form onsubmit={(e) => { e.preventDefault(); handleSubmit(); }} class="space-y-6">
        <div class="space-y-2">
          <Label for="name">Account Name</Label>
          <Input
            id="name"
            type="text"
            bind:value={$form.account.name}
            placeholder="Your company name"
            disabled={$form.processing || !canEditAccount}
          />
          {#if $form.errors['account.name']}
            <p class="text-sm text-red-600">{$form.errors['account.name']}</p>
          {/if}
        </div>

        <div class="space-y-2">
          <Label for="subdomain">Subdomain</Label>
          <div class="flex">
            <Input
              id="subdomain"
              type="text"
              bind:value={$form.account.subdomain}
              placeholder="your-company"
              disabled={$form.processing || !canEditAccount}
              class="rounded-r-none"
            />
            <span class="inline-flex items-center px-3 rounded-r-md border border-l-0 border-gray-300 bg-gray-50 text-gray-500 text-sm">
              .example.com
            </span>
          </div>
          {#if $form.errors['account.subdomain']}
            <p class="text-sm text-red-600">{$form.errors['account.subdomain']}</p>
          {/if}
          <p class="text-sm text-gray-500">Your account's unique subdomain.</p>
        </div>

        {#if canEditAccount}
          <div class="flex justify-end">
            <Button type="submit" disabled={$form.processing}>
              {$form.processing ? 'Saving...' : 'Save changes'}
            </Button>
          </div>
        {/if}
      </form>
    </div>
  {/snippet}
</SettingsLayout>
