<script>
  import { Card } from '$lib/components/ui/card'
  import Header from './Header.svelte'
  import SettingsNav from './SettingsNav.svelte'

  let { user, account, impersonating, children } = $props()
</script>

<div class="min-h-screen bg-gray-50">
  <Header {user} {account} {impersonating} />

  <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
    <div class="grid grid-cols-1 lg:grid-cols-4 gap-6">
      <aside class="lg:col-span-1">
        <SettingsNav />
      </aside>

      <main class="lg:col-span-3">
        <Card>
          {@render children()}
        </Card>
      </main>
    </div>
  </div>
</div>
