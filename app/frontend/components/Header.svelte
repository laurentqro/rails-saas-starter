<script>
  import { page } from '@inertiajs/svelte'
  import { Button } from '$lib/components/ui/button'
  import { DropdownMenu, DropdownMenuContent, DropdownMenuItem, DropdownMenuSeparator, DropdownMenuTrigger } from '$lib/components/ui/dropdown-menu'
  import { Avatar, AvatarFallback } from '$lib/components/ui/avatar'
  import UserDropdown from './UserDropdown.svelte'
  import ImpersonationBanner from './ImpersonationBanner.svelte'

  const user = $derived($page.props.current_user)
  const account = $derived($page.props.current_account)
  const impersonating = $derived($page.props.impersonating_user)

  function getInitials(name) {
    return name
      .split(' ')
      .map(n => n[0])
      .join('')
      .toUpperCase()
      .slice(0, 2)
  }
</script>

{#if impersonating}
  <ImpersonationBanner />
{/if}

<header class="bg-white border-b border-gray-200">
  <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
    <div class="flex justify-between items-center h-16">
      <div class="flex items-center">
        <a href="/app" class="flex items-center space-x-3">
          <div class="h-8 w-8 bg-blue-600 rounded-lg flex items-center justify-center">
            <span class="text-white font-bold text-lg">R</span>
          </div>
          <span class="text-xl font-bold text-gray-900">Rails SaaS</span>
        </a>
      </div>

      <nav class="flex items-center space-x-4">
        <a href="/app" class="text-gray-700 hover:text-gray-900 px-3 py-2 rounded-md text-sm font-medium">
          Dashboard
        </a>
        <a href="/settings/profile" class="text-gray-700 hover:text-gray-900 px-3 py-2 rounded-md text-sm font-medium">
          Settings
        </a>

        <UserDropdown {user} {account} />
      </nav>
    </div>
  </div>
</header>
