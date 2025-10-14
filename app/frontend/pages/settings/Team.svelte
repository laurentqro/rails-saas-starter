<script>
  import { useForm } from '@inertiajs/svelte'
  import SettingsLayout from '../../components/SettingsLayout.svelte'
  import { Button } from '$lib/components/ui/button'
  import { Input } from '$lib/components/ui/input'
  import { Label } from '$lib/components/ui/label'
  import { Badge } from '$lib/components/ui/badge'
  import { Alert, AlertDescription } from '$lib/components/ui/alert'

  let { user, account, impersonating, team_members = [] } = $props()

  const inviteForm = useForm({
    email: ''
  })

  function handleInvite() {
    $inviteForm.post('/team/invitations', {
      preserveScroll: true,
      onSuccess: () => {
        $inviteForm.reset()
      }
    })
  }

  const canManageTeam = user.role === 'owner' || user.role === 'admin'
</script>

<SettingsLayout {user} {account} {impersonating}>
  {#snippet children()}
    <div class="px-4 py-5 sm:p-6">
      <h3 class="text-lg font-semibold text-gray-900 mb-6">Team Members</h3>

      {#if canManageTeam}
        <div class="mb-8 p-4 bg-gray-50 rounded-lg">
          <h4 class="text-sm font-semibold text-gray-900 mb-4">Invite Team Member</h4>
          <form onsubmit={(e) => { e.preventDefault(); handleInvite(); }} class="flex gap-3">
            <div class="flex-1">
              <Input
                type="email"
                bind:value={$inviteForm.email}
                placeholder="colleague@example.com"
                disabled={$inviteForm.processing}
              />
              {#if $inviteForm.errors.email}
                <p class="text-sm text-red-600 mt-1">{$inviteForm.errors.email}</p>
              {/if}
            </div>
            <Button type="submit" disabled={$inviteForm.processing}>
              {$inviteForm.processing ? 'Sending...' : 'Send Invite'}
            </Button>
          </form>
        </div>
      {/if}

      <div class="space-y-3">
        {#each team_members as member}
          <div class="flex items-center justify-between p-4 border border-gray-200 rounded-lg">
            <div class="flex items-center space-x-3">
              <div class="h-10 w-10 bg-gray-200 rounded-full flex items-center justify-center">
                <span class="text-gray-600 font-medium text-sm">
                  {member.name?.[0]?.toUpperCase() || member.email[0].toUpperCase()}
                </span>
              </div>
              <div>
                <p class="text-sm font-medium text-gray-900">{member.name || member.email}</p>
                {#if member.name}
                  <p class="text-sm text-gray-500">{member.email}</p>
                {/if}
              </div>
            </div>
            <Badge variant={member.role === 'owner' ? 'default' : 'secondary'}>
              {member.role}
            </Badge>
          </div>
        {/each}
      </div>

      {#if team_members.length === 0}
        <Alert>
          <AlertDescription>No team members yet. Invite someone to get started!</AlertDescription>
        </Alert>
      {/if}
    </div>
  {/snippet}
</SettingsLayout>
