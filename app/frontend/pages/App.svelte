<script>
  import { page } from '@inertiajs/svelte'

  const user = $derived($page.props.current_user)
  const account = $derived($page.props.current_account)
</script>

<div class="min-h-screen bg-gray-50">
  <header class="bg-white shadow">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6">
      <h1 class="text-3xl font-bold text-gray-900">
        Welcome, {user?.name || user?.email}!
      </h1>
    </div>
  </header>

  <main class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
    <div class="bg-white shadow rounded-lg p-6">
      <h2 class="text-xl font-semibold text-gray-800 mb-4">
        {account?.name}
      </h2>
      <p class="text-gray-600">
        Your main application content goes here.
      </p>
    </div>
  </main>
</div>
