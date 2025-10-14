# UI Migration to shadcn-svelte Implementation Plan

> **For Claude:** Use `${SUPERPOWERS_SKILLS_ROOT}/skills/collaboration/executing-plans/SKILL.md` to implement this plan task-by-task.

**Goal:** Replace PicoCSS with shadcn-svelte component library across all 17 Svelte components for a modern, consistent UI.

**Architecture:** Bottom-up (Component-First) approach - Remove PicoCSS immediately, install full shadcn-svelte library, then migrate components in 5 waves from simplest (Auth) to most complex (Admin). Preserve all Inertia.js forms and Rails backend logic - only UI layer changes.

**Tech Stack:** Svelte 5, shadcn-svelte, Tailwind CSS v4, Inertia.js, Rails 8.0.3

---

## Wave 0: Foundation Setup

### Task 1: Remove PicoCSS from Layouts

**Files:**
- Modify: `app/views/layouts/application.html.erb`
- Modify: `app/views/layouts/admin.html.erb`

**Step 1: Remove PicoCSS from application layout**

Edit `app/views/layouts/application.html.erb` and remove the PicoCSS CDN link:

```erb
<!-- Remove this line -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@picocss/pico@2/css/pico.min.css">
```

**Step 2: Remove PicoCSS from admin layout**

Edit `app/views/layouts/admin.html.erb` and remove the PicoCSS CDN link:

```erb
<!-- Remove this line -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@picocss/pico@2/css/pico.min.css">
```

**Step 3: Verify changes**

Run: `grep -r "picocss" app/views/layouts/`
Expected: No output (no references to PicoCSS)

**Step 4: Commit**

```bash
git add app/views/layouts/application.html.erb app/views/layouts/admin.html.erb
git commit -m "feat: remove PicoCSS from layouts"
```

### Task 2: Install and Configure shadcn-svelte

**Files:**
- Modify: `package.json`
- Create: `app/frontend/lib/components/ui/` (directory)

**Step 1: Initialize shadcn-svelte**

Run: `npx shadcn-svelte@latest init`

When prompted:
- Typescript: No
- Style: Default
- Base color: Slate
- CSS variables: Yes
- Tailwind config location: `tailwind.config.js`
- Components directory: `app/frontend/lib/components/ui`
- Utils directory: `app/frontend/lib/utils`
- Are you using React Server Components: No

**Step 2: Verify configuration files created**

Run: `ls app/frontend/lib/components/ui/ && ls app/frontend/lib/utils.js`
Expected: Directories and utils.js file exist

**Step 3: Install core components**

Run the following commands to install all required components:

```bash
npx shadcn-svelte@latest add button
npx shadcn-svelte@latest add card
npx shadcn-svelte@latest add input
npx shadcn-svelte@latest add label
npx shadcn-svelte@latest add textarea
npx shadcn-svelte@latest add select
npx shadcn-svelte@latest add table
npx shadcn-svelte@latest add tabs
npx shadcn-svelte@latest add dialog
npx shadcn-svelte@latest add alert
npx shadcn-svelte@latest add badge
npx shadcn-svelte@latest add dropdown-menu
npx shadcn-svelte@latest add sheet
npx shadcn-svelte@latest add separator
npx shadcn-svelte@latest add command
npx shadcn-svelte@latest add checkbox
npx shadcn-svelte@latest add avatar
```

**Step 4: Verify components installed**

Run: `ls app/frontend/lib/components/ui/`
Expected: See button/, card/, input/, label/, etc. directories

**Step 5: Commit**

```bash
git add .
git commit -m "feat: install and configure shadcn-svelte with core components"
```

---

## Wave 1: Authentication Pages

### Task 3: Migrate SignIn.svelte

**Files:**
- Modify: `app/frontend/pages/auth/SignIn.svelte`

**Step 1: Read current SignIn component**

Run: `cat app/frontend/pages/auth/SignIn.svelte`
Note the current structure and functionality.

**Step 2: Replace with shadcn-svelte components**

Replace the entire file with:

```svelte
<script>
  import { useForm } from '@inertiajs/svelte'
  import { Button } from '$lib/components/ui/button'
  import { Input } from '$lib/components/ui/input'
  import { Label } from '$lib/components/ui/label'
  import { Card, CardContent, CardDescription, CardHeader, CardTitle } from '$lib/components/ui/card'
  import { Alert, AlertDescription } from '$lib/components/ui/alert'

  let { flash } = $props()

  const form = useForm({
    magic_link: {
      email: ''
    }
  })

  function handleSubmit() {
    $form.post('/magic_links', {
      preserveScroll: true,
      onSuccess: () => {
        // Redirect handled by backend
      }
    })
  }
</script>

<div class="min-h-screen flex items-center justify-center bg-gray-50 px-4 py-12">
  <div class="w-full max-w-md">
    <Card>
      <CardHeader>
        <CardTitle class="text-2xl font-bold text-center">Welcome back</CardTitle>
        <CardDescription class="text-center">Sign in to your account with a magic link</CardDescription>
      </CardHeader>
      <CardContent>
        {#if flash?.error}
          <Alert variant="destructive" class="mb-4">
            <AlertDescription>{flash.error}</AlertDescription>
          </Alert>
        {/if}

        {#if flash?.notice}
          <Alert class="mb-4">
            <AlertDescription>{flash.notice}</AlertDescription>
          </Alert>
        {/if}

        <form on:submit|preventDefault={handleSubmit} class="space-y-4">
          <div class="space-y-2">
            <Label for="email">Email address</Label>
            <Input
              id="email"
              type="email"
              bind:value={$form.magic_link.email}
              placeholder="you@example.com"
              required
              disabled={$form.processing}
            />
            {#if $form.errors['magic_link.email']}
              <p class="text-sm text-red-600">{$form.errors['magic_link.email']}</p>
            {/if}
          </div>

          <Button type="submit" class="w-full" disabled={$form.processing}>
            {$form.processing ? 'Sending...' : 'Send magic link'}
          </Button>
        </form>

        <p class="text-xs text-gray-500 text-center mt-6">
          We'll send you a secure link to sign in without a password.
        </p>
      </CardContent>
    </Card>
  </div>
</div>
```

**Step 3: Test in browser**

Run: `bin/dev`
Visit: http://localhost:3000/
Expected: See new card-based sign-in form with shadcn styling

**Step 4: Test form submission**

Enter a valid email and submit.
Expected: Form submits, "Sending..." state shows, redirects to check email page

**Step 5: Commit**

```bash
git add app/frontend/pages/auth/SignIn.svelte
git commit -m "feat: migrate SignIn page to shadcn-svelte"
```

### Task 4: Migrate CheckEmail.svelte

**Files:**
- Modify: `app/frontend/pages/auth/CheckEmail.svelte`

**Step 1: Read current CheckEmail component**

Run: `cat app/frontend/pages/auth/CheckEmail.svelte`
Note the current structure.

**Step 2: Replace with shadcn-svelte components**

Replace the entire file with:

```svelte
<script>
  import { Card, CardContent, CardDescription, CardHeader, CardTitle } from '$lib/components/ui/card'
  import { Alert, AlertDescription } from '$lib/components/ui/alert'

  let { email } = $props()
</script>

<div class="min-h-screen flex items-center justify-center bg-gray-50 px-4 py-12">
  <div class="w-full max-w-md">
    <Card>
      <CardHeader>
        <div class="mx-auto mb-4 flex h-12 w-12 items-center justify-center rounded-full bg-green-100">
          <svg class="h-6 w-6 text-green-600" fill="none" viewBox="0 0 24 24" stroke="currentColor">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" />
          </svg>
        </div>
        <CardTitle class="text-2xl font-bold text-center">Check your email</CardTitle>
        <CardDescription class="text-center">We sent a magic link to {email}</CardDescription>
      </CardHeader>
      <CardContent>
        <Alert>
          <AlertDescription>
            Click the link in your email to sign in. The link will expire in 15 minutes.
          </AlertDescription>
        </Alert>

        <div class="mt-6 space-y-3 text-sm text-gray-600">
          <p class="font-medium">Didn't receive the email?</p>
          <ul class="list-disc list-inside space-y-1 ml-2">
            <li>Check your spam folder</li>
            <li>Make sure you entered the correct email</li>
            <li>Try requesting a new link</li>
          </ul>
        </div>

        <div class="mt-6 text-center">
          <a href="/" class="text-sm text-blue-600 hover:text-blue-800 font-medium">
            ← Back to sign in
          </a>
        </div>
      </CardContent>
    </Card>
  </div>
</div>
```

**Step 3: Test in browser**

Visit: http://localhost:3000/ and submit email
Expected: Redirected to check email page with card layout and icon

**Step 4: Commit**

```bash
git add app/frontend/pages/auth/CheckEmail.svelte
git commit -m "feat: migrate CheckEmail page to shadcn-svelte"
```

---

## Wave 2: Layout Components

### Task 5: Migrate Header.svelte

**Files:**
- Modify: `app/frontend/components/Header.svelte`

**Step 1: Read current Header component**

Run: `cat app/frontend/components/Header.svelte`
Note the navigation structure and user dropdown.

**Step 2: Replace with shadcn-svelte components**

Replace the entire file with:

```svelte
<script>
  import { Button } from '$lib/components/ui/button'
  import { DropdownMenu, DropdownMenuContent, DropdownMenuItem, DropdownMenuSeparator, DropdownMenuTrigger } from '$lib/components/ui/dropdown-menu'
  import { Avatar, AvatarFallback } from '$lib/components/ui/avatar'
  import UserDropdown from './UserDropdown.svelte'
  import ImpersonationBanner from './ImpersonationBanner.svelte'

  let { user, account, impersonating } = $props()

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
```

**Step 3: Test in browser**

Visit: http://localhost:3000/app
Expected: See new header with logo, navigation, and user dropdown

**Step 4: Commit**

```bash
git add app/frontend/components/Header.svelte
git commit -m "feat: migrate Header component to shadcn-svelte"
```

### Task 6: Migrate UserDropdown.svelte

**Files:**
- Modify: `app/frontend/components/UserDropdown.svelte`

**Step 1: Read current UserDropdown component**

Run: `cat app/frontend/components/UserDropdown.svelte`

**Step 2: Replace with shadcn-svelte components**

Replace the entire file with:

```svelte
<script>
  import { DropdownMenu, DropdownMenuContent, DropdownMenuItem, DropdownMenuLabel, DropdownMenuSeparator, DropdownMenuTrigger } from '$lib/components/ui/dropdown-menu'
  import { Avatar, AvatarFallback } from '$lib/components/ui/avatar'
  import { Button } from '$lib/components/ui/button'
  import { router } from '@inertiajs/svelte'

  let { user, account } = $props()

  function getInitials(name) {
    if (!name) return 'U'
    return name
      .split(' ')
      .map(n => n[0])
      .join('')
      .toUpperCase()
      .slice(0, 2)
  }

  function handleSignOut() {
    router.delete('/session')
  }
</script>

<DropdownMenu>
  <DropdownMenuTrigger asChild>
    <Button variant="ghost" class="relative h-10 w-10 rounded-full">
      <Avatar>
        <AvatarFallback class="bg-blue-600 text-white">
          {getInitials(user.name || user.email)}
        </AvatarFallback>
      </Avatar>
    </Button>
  </DropdownMenuTrigger>
  <DropdownMenuContent class="w-56" align="end">
    <DropdownMenuLabel>
      <div class="flex flex-col space-y-1">
        <p class="text-sm font-medium leading-none">{user.name || user.email}</p>
        <p class="text-xs leading-none text-muted-foreground">{account.name}</p>
      </div>
    </DropdownMenuLabel>
    <DropdownMenuSeparator />
    <DropdownMenuItem on:click={() => router.visit('/settings/profile')}>
      <svg class="mr-2 h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z" />
      </svg>
      Profile
    </DropdownMenuItem>
    <DropdownMenuItem on:click={() => router.visit('/settings/account')}>
      <svg class="mr-2 h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10.325 4.317c.426-1.756 2.924-1.756 3.35 0a1.724 1.724 0 002.573 1.066c1.543-.94 3.31.826 2.37 2.37a1.724 1.724 0 001.065 2.572c1.756.426 1.756 2.924 0 3.35a1.724 1.724 0 00-1.066 2.573c.94 1.543-.826 3.31-2.37 2.37a1.724 1.724 0 00-2.572 1.065c-.426 1.756-2.924 1.756-3.35 0a1.724 1.724 0 00-2.573-1.066c-1.543.94-3.31-.826-2.37-2.37a1.724 1.724 0 00-1.065-2.572c-1.756-.426-1.756-2.924 0-3.35a1.724 1.724 0 001.066-2.573c-.94-1.543.826-3.31 2.37-2.37.996.608 2.296.07 2.572-1.065z" />
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
      </svg>
      Settings
    </DropdownMenuItem>
    <DropdownMenuSeparator />
    <DropdownMenuItem on:click={handleSignOut}>
      <svg class="mr-2 h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 16l4-4m0 0l-4-4m4 4H7m6 4v1a3 3 0 01-3 3H6a3 3 0 01-3-3V7a3 3 0 013-3h4a3 3 0 013 3v1" />
      </svg>
      Sign out
    </DropdownMenuItem>
  </DropdownMenuContent>
</DropdownMenu>
```

**Step 3: Test in browser**

Visit: http://localhost:3000/app
Click on user avatar in header
Expected: Dropdown menu appears with profile, settings, sign out options

**Step 4: Commit**

```bash
git add app/frontend/components/UserDropdown.svelte
git commit -m "feat: migrate UserDropdown to shadcn-svelte"
```

### Task 7: Migrate ImpersonationBanner.svelte

**Files:**
- Modify: `app/frontend/components/ImpersonationBanner.svelte`

**Step 1: Read current ImpersonationBanner component**

Run: `cat app/frontend/components/ImpersonationBanner.svelte`

**Step 2: Replace with shadcn-svelte components**

Replace the entire file with:

```svelte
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
```

**Step 3: Test (if impersonating)**

To test: Sign in as admin, go to users list, click "Impersonate"
Expected: Yellow banner appears at top with "Stop Impersonating" button

**Step 4: Commit**

```bash
git add app/frontend/components/ImpersonationBanner.svelte
git commit -m "feat: migrate ImpersonationBanner to shadcn-svelte"
```

### Task 8: Migrate SettingsLayout.svelte

**Files:**
- Modify: `app/frontend/components/SettingsLayout.svelte`

**Step 1: Read current SettingsLayout component**

Run: `cat app/frontend/components/SettingsLayout.svelte`

**Step 2: Replace with shadcn-svelte components**

Replace the entire file with:

```svelte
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
```

**Step 3: Test in browser**

Visit: http://localhost:3000/settings/profile
Expected: Settings page with sidebar navigation and card-based content area

**Step 4: Commit**

```bash
git add app/frontend/components/SettingsLayout.svelte
git commit -m "feat: migrate SettingsLayout to shadcn-svelte"
```

### Task 9: Migrate SettingsNav.svelte

**Files:**
- Modify: `app/frontend/components/SettingsNav.svelte`

**Step 1: Read current SettingsNav component**

Run: `cat app/frontend/components/SettingsNav.svelte`

**Step 2: Replace with shadcn-svelte components**

Replace the entire file with:

```svelte
<script>
  import { page } from '@inertiajs/svelte'

  const navItems = [
    { href: '/settings/profile', label: 'Profile', icon: 'user' },
    { href: '/settings/account', label: 'Account', icon: 'building' },
    { href: '/settings/notifications', label: 'Notifications', icon: 'bell' },
    { href: '/settings/team', label: 'Team', icon: 'users' },
    { href: '/settings/billing', label: 'Billing', icon: 'credit-card' }
  ]

  function isActive(href) {
    return $page.url === href
  }

  const icons = {
    user: 'M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z',
    building: 'M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6',
    bell: 'M15 17h5l-1.405-1.405A2.032 2.032 0 0118 14.158V11a6.002 6.002 0 00-4-5.659V5a2 2 0 10-4 0v.341C7.67 6.165 6 8.388 6 11v3.159c0 .538-.214 1.055-.595 1.436L4 17h5m6 0v1a3 3 0 11-6 0v-1m6 0H9',
    users: 'M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z',
    'credit-card': 'M3 10h18M7 15h1m4 0h1m-7 4h12a3 3 0 003-3V8a3 3 0 00-3-3H6a3 3 0 00-3 3v8a3 3 0 003 3z'
  }
</script>

<nav class="space-y-1">
  {#each navItems as item}
    <a
      href={item.href}
      class="flex items-center px-3 py-2 text-sm font-medium rounded-md transition-colors {
        isActive(item.href)
          ? 'bg-blue-50 text-blue-700'
          : 'text-gray-700 hover:bg-gray-50 hover:text-gray-900'
      }"
    >
      <svg class="mr-3 h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d={icons[item.icon]} />
      </svg>
      {item.label}
    </a>
  {/each}
</nav>
```

**Step 3: Test in browser**

Visit: http://localhost:3000/settings/profile
Expected: See sidebar with navigation items, current page highlighted

**Step 4: Commit**

```bash
git add app/frontend/components/SettingsNav.svelte
git commit -m "feat: migrate SettingsNav to shadcn-svelte"
```

### Task 10: Migrate AdminLayout.svelte

**Files:**
- Modify: `app/frontend/components/AdminLayout.svelte`

**Step 1: Read current AdminLayout component**

Run: `cat app/frontend/components/AdminLayout.svelte`

**Step 2: Replace with shadcn-svelte components**

Replace the entire file with:

```svelte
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
```

**Step 3: Test in browser**

Visit: http://localhost:3000/admin (requires admin login)
Expected: Admin layout with dark header, sidebar, content area

**Step 4: Commit**

```bash
git add app/frontend/components/AdminLayout.svelte
git commit -m "feat: migrate AdminLayout to shadcn-svelte"
```

### Task 11: Migrate AdminNav.svelte

**Files:**
- Modify: `app/frontend/components/AdminNav.svelte`

**Step 1: Read current AdminNav component**

Run: `cat app/frontend/components/AdminNav.svelte`

**Step 2: Replace with shadcn-svelte components**

Replace the entire file with:

```svelte
<script>
  import { page } from '@inertiajs/svelte'

  const navItems = [
    { href: '/admin', label: 'Dashboard', icon: 'chart' },
    { href: '/admin/users', label: 'Users', icon: 'users' },
    { href: '/admin/accounts', label: 'Accounts', icon: 'building' },
    { href: '/admin/subscriptions', label: 'Subscriptions', icon: 'credit-card' },
    { href: '/admin/admins', label: 'Admins', icon: 'shield' }
  ]

  function isActive(href) {
    if (href === '/admin') {
      return $page.url === href
    }
    return $page.url.startsWith(href)
  }

  const icons = {
    chart: 'M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z',
    users: 'M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z',
    building: 'M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6',
    'credit-card': 'M3 10h18M7 15h1m4 0h1m-7 4h12a3 3 0 003-3V8a3 3 0 00-3-3H6a3 3 0 00-3 3v8a3 3 0 003 3z',
    shield: 'M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z'
  }
</script>

<nav class="space-y-1">
  {#each navItems as item}
    <a
      href={item.href}
      class="flex items-center px-3 py-2 text-sm font-medium rounded-md transition-colors {
        isActive(item.href)
          ? 'bg-blue-50 text-blue-700'
          : 'text-gray-700 hover:bg-gray-50 hover:text-gray-900'
      }"
    >
      <svg class="mr-3 h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d={icons[item.icon]} />
      </svg>
      {item.label}
    </a>
  {/each}
</nav>
```

**Step 3: Test in browser**

Visit: http://localhost:3000/admin
Expected: Admin sidebar navigation with icons, active state highlighting

**Step 4: Commit**

```bash
git add app/frontend/components/AdminNav.svelte
git commit -m "feat: migrate AdminNav to shadcn-svelte"
```

---

## Wave 3: Settings Pages

### Task 12: Migrate Profile.svelte

**Files:**
- Modify: `app/frontend/pages/settings/Profile.svelte`

**Step 1: Read current Profile component**

Run: `cat app/frontend/pages/settings/Profile.svelte`

**Step 2: Replace with shadcn-svelte components**

Replace the entire file with:

```svelte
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

      <form on:submit|preventDefault={handleSubmit} class="space-y-6">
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
```

**Step 3: Test in browser**

Visit: http://localhost:3000/settings/profile
Expected: Profile form with shadcn Input and Button components

**Step 4: Test form submission**

Update name and submit
Expected: Form saves, shows success message

**Step 5: Commit**

```bash
git add app/frontend/pages/settings/Profile.svelte
git commit -m "feat: migrate Profile settings page to shadcn-svelte"
```

### Task 13: Migrate Account.svelte

**Files:**
- Modify: `app/frontend/pages/settings/Account.svelte`

**Step 1: Read current Account component**

Run: `cat app/frontend/pages/settings/Account.svelte`

**Step 2: Replace with shadcn-svelte components**

Replace the entire file with:

```svelte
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

      <form on:submit|preventDefault={handleSubmit} class="space-y-6">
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
```

**Step 3: Test in browser**

Visit: http://localhost:3000/settings/account
Expected: Account settings form with subdomain field

**Step 4: Test permissions**

Test as member role (should see disabled form with alert)
Test as owner role (should be able to edit)

**Step 5: Commit**

```bash
git add app/frontend/pages/settings/Account.svelte
git commit -m "feat: migrate Account settings page to shadcn-svelte"
```

### Task 14: Migrate Notifications.svelte

**Files:**
- Modify: `app/frontend/pages/settings/Notifications.svelte`

**Step 1: Read current Notifications component**

Run: `cat app/frontend/pages/settings/Notifications.svelte`

**Step 2: Replace with shadcn-svelte components**

Replace the entire file with:

```svelte
<script>
  import { useForm } from '@inertiajs/svelte'
  import SettingsLayout from '../../components/SettingsLayout.svelte'
  import { Checkbox } from '$lib/components/ui/checkbox'
  import { Label } from '$lib/components/ui/label'
  import { Alert, AlertDescription } from '$lib/components/ui/alert'

  let { user, account, impersonating } = $props()

  const form = useForm({
    user: {
      email_lifecycle_notifications: user.email_lifecycle_notifications
    }
  })

  function handleToggle() {
    $form.patch('/settings/notifications', {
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
      <h3 class="text-lg font-semibold text-gray-900 mb-6">Email Notifications</h3>

      <div class="space-y-6">
        <!-- Security Emails Section -->
        <div>
          <h4 class="text-base font-semibold text-gray-900 mb-3">Security Notifications</h4>
          <p class="text-sm text-gray-600 mb-4">
            Security emails are always sent to protect your account. These include notifications about password changes, suspicious logins, and account deletion requests.
          </p>
          <Alert>
            <div class="flex items-start">
              <svg class="w-5 h-5 text-blue-600 mr-2 mt-0.5 flex-shrink-0" fill="currentColor" viewBox="0 0 20 20">
                <path fill-rule="evenodd" d="M5 9V7a5 5 0 0110 0v2a2 2 0 012 2v5a2 2 0 01-2 2H5a2 2 0 01-2-2v-5a2 2 0 012-2zm8-2v2H7V7a3 3 0 016 0z" clip-rule="evenodd"></path>
              </svg>
              <AlertDescription class="font-medium">Always enabled for your security</AlertDescription>
            </div>
          </Alert>
        </div>

        <!-- Lifecycle Emails Section -->
        <div class="pt-6 border-t border-gray-200">
          <h4 class="text-base font-semibold text-gray-900 mb-3">Account Activity Notifications</h4>
          <p class="text-sm text-gray-600 mb-4">
            Receive emails about account activity such as welcome messages, invitations, and role changes.
          </p>

          <div class="flex items-start space-x-3">
            <Checkbox
              id="lifecycle"
              checked={$form.user.email_lifecycle_notifications}
              onCheckedChange={(checked) => {
                $form.user.email_lifecycle_notifications = checked
                handleToggle()
              }}
              disabled={$form.processing}
            />
            <div class="flex-1">
              <Label for="lifecycle" class="text-sm font-medium text-gray-900 cursor-pointer">
                Send me account activity notifications
              </Label>
              <div class="mt-3 text-sm text-gray-500">
                <p class="mb-2">This includes:</p>
                <ul class="list-disc list-inside space-y-1 ml-2">
                  <li>Welcome emails</li>
                  <li>Team invitations</li>
                  <li>Role changes</li>
                </ul>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  {/snippet}
</SettingsLayout>
```

**Step 3: Test in browser**

Visit: http://localhost:3000/settings/notifications
Expected: Notifications page with checkbox for lifecycle emails

**Step 4: Test checkbox toggle**

Toggle the checkbox
Expected: Form submits, preference saves

**Step 5: Commit**

```bash
git add app/frontend/pages/settings/Notifications.svelte
git commit -m "feat: migrate Notifications settings page to shadcn-svelte"
```

### Task 15: Migrate Team.svelte

**Files:**
- Modify: `app/frontend/pages/settings/Team.svelte`

**Step 1: Read current Team component**

Run: `cat app/frontend/pages/settings/Team.svelte`

**Step 2: Replace with shadcn-svelte components**

Replace the entire file with:

```svelte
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
          <form on:submit|preventDefault={handleInvite} class="flex gap-3">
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
```

**Step 3: Test in browser**

Visit: http://localhost:3000/settings/team
Expected: Team page with member list and invite form (if admin/owner)

**Step 4: Test invite**

Enter email and submit (as admin/owner)
Expected: Invitation sent

**Step 5: Commit**

```bash
git add app/frontend/pages/settings/Team.svelte
git commit -m "feat: migrate Team settings page to shadcn-svelte"
```

### Task 16: Migrate Billing.svelte

**Files:**
- Modify: `app/frontend/pages/settings/Billing.svelte`

**Step 1: Read current Billing component**

Run: `cat app/frontend/pages/settings/Billing.svelte`

**Step 2: Replace with shadcn-svelte components**

Replace the entire file with:

```svelte
<script>
  import SettingsLayout from '../../components/SettingsLayout.svelte'
  import { Button } from '$lib/components/ui/button'
  import { Badge } from '$lib/components/ui/badge'
  import { Alert, AlertDescription } from '$lib/components/ui/alert'

  let { user, account, impersonating, subscription } = $props()

  const canManageBilling = user.role === 'owner' || user.role === 'admin'
</script>

<SettingsLayout {user} {account} {impersonating}>
  {#snippet children()}
    <div class="px-4 py-5 sm:p-6">
      <h3 class="text-lg font-semibold text-gray-900 mb-6">Billing & Subscription</h3>

      {#if !canManageBilling}
        <Alert>
          <AlertDescription>
            Only account owners and admins can manage billing.
          </AlertDescription>
        </Alert>
      {:else if subscription}
        <div class="space-y-6">
          <div class="p-4 border border-gray-200 rounded-lg">
            <div class="flex items-center justify-between mb-4">
              <h4 class="text-base font-semibold text-gray-900">Current Plan</h4>
              <Badge variant={subscription.status === 'active' ? 'default' : 'secondary'}>
                {subscription.status}
              </Badge>
            </div>

            <div class="space-y-2 text-sm">
              <div class="flex justify-between">
                <span class="text-gray-600">Plan:</span>
                <span class="font-medium text-gray-900">{subscription.product_name || 'Pro Plan'}</span>
              </div>
              {#if subscription.current_period_end}
                <div class="flex justify-between">
                  <span class="text-gray-600">Renewal Date:</span>
                  <span class="font-medium text-gray-900">
                    {new Date(subscription.current_period_end).toLocaleDateString()}
                  </span>
                </div>
              {/if}
            </div>
          </div>

          <div class="flex gap-3">
            <Button variant="outline">Change Plan</Button>
            <Button variant="outline">Update Payment Method</Button>
            <Button variant="destructive">Cancel Subscription</Button>
          </div>
        </div>
      {:else}
        <Alert>
          <AlertDescription>
            No active subscription. Upgrade to unlock premium features.
          </AlertDescription>
        </Alert>
        <div class="mt-6">
          <Button>Upgrade Now</Button>
        </div>
      {/if}
    </div>
  {/snippet}
</SettingsLayout>
```

**Step 3: Test in browser**

Visit: http://localhost:3000/settings/billing
Expected: Billing page with subscription info or upgrade prompt

**Step 4: Commit**

```bash
git add app/frontend/pages/settings/Billing.svelte
git commit -m "feat: migrate Billing settings page to shadcn-svelte"
```

---

## Wave 4: Admin Pages

### Task 17: Migrate Admin Dashboard

**Files:**
- Modify: `app/frontend/pages/admin/Dashboard.svelte`

**Step 1: Read current Dashboard component**

Run: `cat app/frontend/pages/admin/Dashboard.svelte`

**Step 2: Replace with shadcn-svelte components**

Replace the entire file with:

```svelte
<script>
  import AdminLayout from '../../components/AdminLayout.svelte'
  import { Card, CardContent, CardHeader, CardTitle } from '$lib/components/ui/card'

  let { stats, flash } = $props()
</script>

<AdminLayout {flash}>
  {#snippet children()}
    <div class="space-y-6">
      <h1 class="text-3xl font-bold text-gray-900">Dashboard</h1>

      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
        <Card>
          <CardHeader>
            <CardTitle class="text-sm font-medium text-gray-600">Total Users</CardTitle>
          </CardHeader>
          <CardContent>
            <div class="text-3xl font-bold text-gray-900">{stats.users_count || 0}</div>
          </CardContent>
        </Card>

        <Card>
          <CardHeader>
            <CardTitle class="text-sm font-medium text-gray-600">Total Accounts</CardTitle>
          </CardHeader>
          <CardContent>
            <div class="text-3xl font-bold text-gray-900">{stats.accounts_count || 0}</div>
          </CardContent>
        </Card>

        <Card>
          <CardHeader>
            <CardTitle class="text-sm font-medium text-gray-600">Active Subscriptions</CardTitle>
          </CardHeader>
          <CardContent>
            <div class="text-3xl font-bold text-gray-900">{stats.active_subscriptions_count || 0}</div>
          </CardContent>
        </Card>

        <Card>
          <CardHeader>
            <CardTitle class="text-sm font-medium text-gray-600">Trial Subscriptions</CardTitle>
          </CardHeader>
          <CardContent>
            <div class="text-3xl font-bold text-gray-900">{stats.trial_subscriptions_count || 0}</div>
          </CardContent>
        </Card>
      </div>
    </div>
  {/snippet}
</AdminLayout>
```

**Step 3: Test in browser**

Visit: http://localhost:3000/admin
Expected: Dashboard with 4 stat cards

**Step 4: Commit**

```bash
git add app/frontend/pages/admin/Dashboard.svelte
git commit -m "feat: migrate Admin Dashboard to shadcn-svelte"
```

### Task 18: Migrate Admin Users Index

**Files:**
- Modify: `app/frontend/pages/admin/users/Index.svelte`

**Step 1: Read current users Index component**

Run: `cat app/frontend/pages/admin/users/Index.svelte`

**Step 2: Replace with shadcn-svelte components**

Replace the entire file with:

```svelte
<script>
  import AdminLayout from '../../../components/AdminLayout.svelte'
  import { Card } from '$lib/components/ui/card'
  import { Input } from '$lib/components/ui/input'
  import { Button } from '$lib/components/ui/button'
  import { Badge } from '$lib/components/ui/badge'
  import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '$lib/components/ui/table'
  import { router } from '@inertiajs/svelte'

  let { users, flash, search = '' } = $props()

  let searchValue = $state(search)

  function handleSearch() {
    router.get('/admin/users', { search: searchValue }, { preserveState: true })
  }

  function viewUser(userId) {
    router.visit(`/admin/users/${userId}`)
  }
</script>

<AdminLayout {flash}>
  {#snippet children()}
    <div class="space-y-6">
      <div class="flex items-center justify-between">
        <h1 class="text-3xl font-bold text-gray-900">Users</h1>
      </div>

      <Card>
        <div class="p-6">
          <form on:submit|preventDefault={handleSearch} class="flex gap-3 mb-6">
            <Input
              type="search"
              bind:value={searchValue}
              placeholder="Search by name or email..."
              class="flex-1"
            />
            <Button type="submit">Search</Button>
          </form>

          <Table>
            <TableHeader>
              <TableRow>
                <TableHead>Name</TableHead>
                <TableHead>Email</TableHead>
                <TableHead>Account</TableHead>
                <TableHead>Role</TableHead>
                <TableHead>Actions</TableHead>
              </TableRow>
            </TableHeader>
            <TableBody>
              {#each users as user}
                <TableRow>
                  <TableCell class="font-medium">{user.name || '—'}</TableCell>
                  <TableCell>{user.email}</TableCell>
                  <TableCell>{user.account?.name || '—'}</TableCell>
                  <TableCell>
                    <Badge variant={user.role === 'owner' ? 'default' : 'secondary'}>
                      {user.role}
                    </Badge>
                  </TableCell>
                  <TableCell>
                    <Button variant="ghost" size="sm" on:click={() => viewUser(user.id)}>
                      View
                    </Button>
                  </TableCell>
                </TableRow>
              {/each}
            </TableBody>
          </Table>

          {#if users.length === 0}
            <div class="text-center py-8 text-gray-500">
              No users found.
            </div>
          {/if}
        </div>
      </Card>
    </div>
  {/snippet}
</AdminLayout>
```

**Step 3: Test in browser**

Visit: http://localhost:3000/admin/users
Expected: Users list with search, table layout

**Step 4: Test search**

Enter search term and submit
Expected: Results filter

**Step 5: Commit**

```bash
git add app/frontend/pages/admin/users/Index.svelte
git commit -m "feat: migrate Admin Users Index to shadcn-svelte"
```

### Task 19: Migrate Admin Users Show

**Files:**
- Modify: `app/frontend/pages/admin/users/Show.svelte`

**Step 1: Read current users Show component**

Run: `cat app/frontend/pages/admin/users/Show.svelte`

**Step 2: Replace with shadcn-svelte components**

Replace the entire file with:

```svelte
<script>
  import AdminLayout from '../../../components/AdminLayout.svelte'
  import { Card, CardContent, CardHeader, CardTitle } from '$lib/components/ui/card'
  import { Button } from '$lib/components/ui/button'
  import { Badge } from '$lib/components/ui/badge'
  import { Label } from '$lib/components/ui/label'
  import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from '$lib/components/ui/select'
  import { router, useForm } from '@inertiajs/svelte'

  let { user: targetUser, flash } = $props()

  const roleForm = useForm({
    user: {
      role: targetUser.role
    }
  })

  function updateRole() {
    $roleForm.patch(`/admin/users/${targetUser.id}`)
  }

  function deleteUser() {
    if (confirm(`Are you sure you want to delete ${targetUser.email}?`)) {
      router.delete(`/admin/users/${targetUser.id}`)
    }
  }

  function impersonate() {
    router.post('/admin/impersonations', { user_id: targetUser.id })
  }
</script>

<AdminLayout {flash}>
  {#snippet children()}
    <div class="space-y-6">
      <div class="flex items-center justify-between">
        <h1 class="text-3xl font-bold text-gray-900">User Details</h1>
        <Button variant="outline" on:click={() => router.visit('/admin/users')}>
          ← Back to Users
        </Button>
      </div>

      <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <div class="lg:col-span-2 space-y-6">
          <Card>
            <CardHeader>
              <CardTitle>User Information</CardTitle>
            </CardHeader>
            <CardContent class="space-y-4">
              <div>
                <Label class="text-gray-600">Name</Label>
                <p class="text-gray-900 font-medium">{targetUser.name || '—'}</p>
              </div>
              <div>
                <Label class="text-gray-600">Email</Label>
                <p class="text-gray-900 font-medium">{targetUser.email}</p>
              </div>
              <div>
                <Label class="text-gray-600">Account</Label>
                <p class="text-gray-900 font-medium">{targetUser.account?.name || '—'}</p>
              </div>
              <div>
                <Label class="text-gray-600">Role</Label>
                <Badge variant={targetUser.role === 'owner' ? 'default' : 'secondary'}>
                  {targetUser.role}
                </Badge>
              </div>
            </CardContent>
          </Card>

          <Card>
            <CardHeader>
              <CardTitle>Update Role</CardTitle>
            </CardHeader>
            <CardContent>
              <form on:submit|preventDefault={updateRole} class="space-y-4">
                <div class="space-y-2">
                  <Label for="role">Role</Label>
                  <Select
                    selected={{ value: $roleForm.user.role, label: $roleForm.user.role }}
                    onSelectedChange={(selected) => {
                      $roleForm.user.role = selected.value
                    }}
                  >
                    <SelectTrigger id="role">
                      <SelectValue placeholder="Select role" />
                    </SelectTrigger>
                    <SelectContent>
                      <SelectItem value="member">member</SelectItem>
                      <SelectItem value="admin">admin</SelectItem>
                      <SelectItem value="owner">owner</SelectItem>
                    </SelectContent>
                  </Select>
                </div>
                <Button type="submit" disabled={$roleForm.processing}>
                  {$roleForm.processing ? 'Updating...' : 'Update Role'}
                </Button>
              </form>
            </CardContent>
          </Card>
        </div>

        <div class="space-y-6">
          <Card>
            <CardHeader>
              <CardTitle>Actions</CardTitle>
            </CardHeader>
            <CardContent class="space-y-3">
              <Button variant="outline" class="w-full" on:click={impersonate}>
                Impersonate User
              </Button>
              <Button variant="destructive" class="w-full" on:click={deleteUser}>
                Delete User
              </Button>
            </CardContent>
          </Card>
        </div>
      </div>
    </div>
  {/snippet}
</AdminLayout>
```

**Step 3: Test in browser**

Visit: http://localhost:3000/admin/users/[id]
Expected: User detail page with info, role update, actions

**Step 4: Test role update**

Change role and submit
Expected: Role updates successfully

**Step 5: Commit**

```bash
git add app/frontend/pages/admin/users/Show.svelte
git commit -m "feat: migrate Admin Users Show to shadcn-svelte"
```

### Task 20: Migrate Admin Accounts Index

**Files:**
- Modify: `app/frontend/pages/admin/accounts/Index.svelte`

**Step 1: Read current accounts Index component**

Run: `cat app/frontend/pages/admin/accounts/Index.svelte`

**Step 2: Replace with shadcn-svelte components**

Replace the entire file with:

```svelte
<script>
  import AdminLayout from '../../../components/AdminLayout.svelte'
  import { Card } from '$lib/components/ui/card'
  import { Input } from '$lib/components/ui/input'
  import { Button } from '$lib/components/ui/button'
  import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '$lib/components/ui/table'
  import { router } from '@inertiajs/svelte'

  let { accounts, flash, search = '' } = $props()

  let searchValue = $state(search)

  function handleSearch() {
    router.get('/admin/accounts', { search: searchValue }, { preserveState: true })
  }

  function viewAccount(accountId) {
    router.visit(`/admin/accounts/${accountId}`)
  }
</script>

<AdminLayout {flash}>
  {#snippet children()}
    <div class="space-y-6">
      <div class="flex items-center justify-between">
        <h1 class="text-3xl font-bold text-gray-900">Accounts</h1>
      </div>

      <Card>
        <div class="p-6">
          <form on:submit|preventDefault={handleSearch} class="flex gap-3 mb-6">
            <Input
              type="search"
              bind:value={searchValue}
              placeholder="Search by name or subdomain..."
              class="flex-1"
            />
            <Button type="submit">Search</Button>
          </form>

          <Table>
            <TableHeader>
              <TableRow>
                <TableHead>Name</TableHead>
                <TableHead>Subdomain</TableHead>
                <TableHead>Owner</TableHead>
                <TableHead>Users</TableHead>
                <TableHead>Actions</TableHead>
              </TableRow>
            </TableHeader>
            <TableBody>
              {#each accounts as account}
                <TableRow>
                  <TableCell class="font-medium">{account.name}</TableCell>
                  <TableCell>{account.subdomain}</TableCell>
                  <TableCell>{account.owner?.email || '—'}</TableCell>
                  <TableCell>{account.users_count || 0}</TableCell>
                  <TableCell>
                    <Button variant="ghost" size="sm" on:click={() => viewAccount(account.id)}>
                      View
                    </Button>
                  </TableCell>
                </TableRow>
              {/each}
            </TableBody>
          </Table>

          {#if accounts.length === 0}
            <div class="text-center py-8 text-gray-500">
              No accounts found.
            </div>
          {/if}
        </div>
      </Card>
    </div>
  {/snippet}
</AdminLayout>
```

**Step 3: Test in browser**

Visit: http://localhost:3000/admin/accounts
Expected: Accounts list with search, table

**Step 4: Commit**

```bash
git add app/frontend/pages/admin/accounts/Index.svelte
git commit -m "feat: migrate Admin Accounts Index to shadcn-svelte"
```

### Task 21: Migrate Admin Accounts Show

**Files:**
- Modify: `app/frontend/pages/admin/accounts/Show.svelte`

**Step 1: Read current accounts Show component**

Run: `cat app/frontend/pages/admin/accounts/Show.svelte`

**Step 2: Replace with shadcn-svelte components**

Replace the entire file with:

```svelte
<script>
  import AdminLayout from '../../../components/AdminLayout.svelte'
  import { Card, CardContent, CardHeader, CardTitle } from '$lib/components/ui/card'
  import { Button } from '$lib/components/ui/button'
  import { Badge } from '$lib/components/ui/badge'
  import { Label } from '$lib/components/ui/label'
  import { router } from '@inertiajs/svelte'

  let { account, users = [], flash } = $props()

  function deleteAccount() {
    if (confirm(`Are you sure you want to delete ${account.name}?`)) {
      router.delete(`/admin/accounts/${account.id}`)
    }
  }
</script>

<AdminLayout {flash}>
  {#snippet children()}
    <div class="space-y-6">
      <div class="flex items-center justify-between">
        <h1 class="text-3xl font-bold text-gray-900">Account Details</h1>
        <Button variant="outline" on:click={() => router.visit('/admin/accounts')}>
          ← Back to Accounts
        </Button>
      </div>

      <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <div class="lg:col-span-2 space-y-6">
          <Card>
            <CardHeader>
              <CardTitle>Account Information</CardTitle>
            </CardHeader>
            <CardContent class="space-y-4">
              <div>
                <Label class="text-gray-600">Name</Label>
                <p class="text-gray-900 font-medium">{account.name}</p>
              </div>
              <div>
                <Label class="text-gray-600">Subdomain</Label>
                <p class="text-gray-900 font-medium">{account.subdomain}.example.com</p>
              </div>
              <div>
                <Label class="text-gray-600">Owner</Label>
                <p class="text-gray-900 font-medium">{account.owner?.email || '—'}</p>
              </div>
            </CardContent>
          </Card>

          <Card>
            <CardHeader>
              <CardTitle>Users ({users.length})</CardTitle>
            </CardHeader>
            <CardContent>
              <div class="space-y-3">
                {#each users as user}
                  <div class="flex items-center justify-between p-3 border border-gray-200 rounded-lg">
                    <div>
                      <p class="font-medium text-gray-900">{user.name || user.email}</p>
                      {#if user.name}
                        <p class="text-sm text-gray-500">{user.email}</p>
                      {/if}
                    </div>
                    <Badge variant={user.role === 'owner' ? 'default' : 'secondary'}>
                      {user.role}
                    </Badge>
                  </div>
                {/each}
              </div>

              {#if users.length === 0}
                <p class="text-gray-500 text-center py-4">No users in this account.</p>
              {/if}
            </CardContent>
          </Card>
        </div>

        <div>
          <Card>
            <CardHeader>
              <CardTitle>Actions</CardTitle>
            </CardHeader>
            <CardContent>
              <Button variant="destructive" class="w-full" on:click={deleteAccount}>
                Delete Account
              </Button>
            </CardContent>
          </Card>
        </div>
      </div>
    </div>
  {/snippet}
</AdminLayout>
```

**Step 3: Test in browser**

Visit: http://localhost:3000/admin/accounts/[id]
Expected: Account detail page with users list

**Step 4: Commit**

```bash
git add app/frontend/pages/admin/accounts/Show.svelte
git commit -m "feat: migrate Admin Accounts Show to shadcn-svelte"
```

### Task 22: Migrate Admin Subscriptions Index

**Files:**
- Modify: `app/frontend/pages/admin/subscriptions/Index.svelte`

**Step 1: Read current subscriptions Index**

Run: `cat app/frontend/pages/admin/subscriptions/Index.svelte`

**Step 2: Replace with shadcn-svelte components**

Replace the entire file with:

```svelte
<script>
  import AdminLayout from '../../../components/AdminLayout.svelte'
  import { Card } from '$lib/components/ui/card'
  import { Badge } from '$lib/components/ui/badge'
  import { Button } from '$lib/components/ui/button'
  import { Tabs, TabsContent, TabsList, TabsTrigger } from '$lib/components/ui/tabs'
  import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '$lib/components/ui/table'
  import { router } from '@inertiajs/svelte'

  let { subscriptions, flash, status = 'all' } = $props()

  function filterByStatus(newStatus) {
    router.get('/admin/subscriptions', { status: newStatus }, { preserveState: true })
  }
</script>

<AdminLayout {flash}>
  {#snippet children()}
    <div class="space-y-6">
      <h1 class="text-3xl font-bold text-gray-900">Subscriptions</h1>

      <Tabs value={status} onValueChange={(value) => filterByStatus(value)}>
        <TabsList>
          <TabsTrigger value="all">All</TabsTrigger>
          <TabsTrigger value="active">Active</TabsTrigger>
          <TabsTrigger value="trialing">Trialing</TabsTrigger>
          <TabsTrigger value="past_due">Past Due</TabsTrigger>
          <TabsTrigger value="canceled">Canceled</TabsTrigger>
        </TabsList>

        <TabsContent value={status} class="mt-6">
          <Card>
            <div class="p-6">
              <Table>
                <TableHeader>
                  <TableRow>
                    <TableHead>Account</TableHead>
                    <TableHead>Status</TableHead>
                    <TableHead>Product</TableHead>
                    <TableHead>Period End</TableHead>
                  </TableRow>
                </TableHeader>
                <TableBody>
                  {#each subscriptions as subscription}
                    <TableRow>
                      <TableCell class="font-medium">{subscription.account?.name || '—'}</TableCell>
                      <TableCell>
                        <Badge variant={subscription.status === 'active' ? 'default' : 'secondary'}>
                          {subscription.status}
                        </Badge>
                      </TableCell>
                      <TableCell>{subscription.product_name || '—'}</TableCell>
                      <TableCell>
                        {subscription.current_period_end
                          ? new Date(subscription.current_period_end).toLocaleDateString()
                          : '—'}
                      </TableCell>
                    </TableRow>
                  {/each}
                </TableBody>
              </Table>

              {#if subscriptions.length === 0}
                <div class="text-center py-8 text-gray-500">
                  No subscriptions found.
                </div>
              {/if}
            </div>
          </Card>
        </TabsContent>
      </Tabs>
    </div>
  {/snippet}
</AdminLayout>
```

**Step 3: Test in browser**

Visit: http://localhost:3000/admin/subscriptions
Expected: Subscriptions list with status tabs

**Step 4: Test tabs**

Click on different status tabs
Expected: List filters by status

**Step 5: Commit**

```bash
git add app/frontend/pages/admin/subscriptions/Index.svelte
git commit -m "feat: migrate Admin Subscriptions Index to shadcn-svelte"
```

### Task 23: Migrate Admin Admins Index

**Files:**
- Modify: `app/frontend/pages/admin/admins/Index.svelte`

**Step 1: Read current admins Index**

Run: `cat app/frontend/pages/admin/admins/Index.svelte`

**Step 2: Replace with shadcn-svelte components**

Replace the entire file with:

```svelte
<script>
  import AdminLayout from '../../../components/AdminLayout.svelte'
  import { Card } from '$lib/components/ui/card'
  import { Button } from '$lib/components/ui/button'
  import { Input } from '$lib/components/ui/input'
  import { Label } from '$lib/components/ui/label'
  import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '$lib/components/ui/table'
  import { Dialog, DialogContent, DialogDescription, DialogHeader, DialogTitle, DialogTrigger } from '$lib/components/ui/dialog'
  import { router, useForm } from '@inertiajs/svelte'

  let { admins, flash, current_admin } = $props()

  const createForm = useForm({
    admin: {
      email: '',
      password: ''
    }
  })

  let dialogOpen = $state(false)

  function handleCreate() {
    $createForm.post('/admin/admins', {
      onSuccess: () => {
        dialogOpen = false
        $createForm.reset()
      }
    })
  }

  function deleteAdmin(adminId) {
    if (confirm('Are you sure you want to delete this admin?')) {
      router.delete(`/admin/admins/${adminId}`)
    }
  }
</script>

<AdminLayout {flash}>
  {#snippet children()}
    <div class="space-y-6">
      <div class="flex items-center justify-between">
        <h1 class="text-3xl font-bold text-gray-900">Admins</h1>

        <Dialog bind:open={dialogOpen}>
          <DialogTrigger asChild let:builder>
            <Button builders={[builder]}>Add Admin</Button>
          </DialogTrigger>
          <DialogContent>
            <DialogHeader>
              <DialogTitle>Create New Admin</DialogTitle>
              <DialogDescription>Add a new administrator to the system.</DialogDescription>
            </DialogHeader>
            <form on:submit|preventDefault={handleCreate} class="space-y-4">
              <div class="space-y-2">
                <Label for="email">Email</Label>
                <Input
                  id="email"
                  type="email"
                  bind:value={$createForm.admin.email}
                  placeholder="admin@example.com"
                  disabled={$createForm.processing}
                />
                {#if $createForm.errors['admin.email']}
                  <p class="text-sm text-red-600">{$createForm.errors['admin.email']}</p>
                {/if}
              </div>

              <div class="space-y-2">
                <Label for="password">Password</Label>
                <Input
                  id="password"
                  type="password"
                  bind:value={$createForm.admin.password}
                  placeholder="••••••••"
                  disabled={$createForm.processing}
                />
                {#if $createForm.errors['admin.password']}
                  <p class="text-sm text-red-600">{$createForm.errors['admin.password']}</p>
                {/if}
              </div>

              <div class="flex justify-end gap-3">
                <Button type="button" variant="outline" on:click={() => dialogOpen = false}>
                  Cancel
                </Button>
                <Button type="submit" disabled={$createForm.processing}>
                  {$createForm.processing ? 'Creating...' : 'Create Admin'}
                </Button>
              </div>
            </form>
          </DialogContent>
        </Dialog>
      </div>

      <Card>
        <div class="p-6">
          <Table>
            <TableHeader>
              <TableRow>
                <TableHead>Email</TableHead>
                <TableHead>Created</TableHead>
                <TableHead>Actions</TableHead>
              </TableRow>
            </TableHeader>
            <TableBody>
              {#each admins as admin}
                <TableRow>
                  <TableCell class="font-medium">{admin.email}</TableCell>
                  <TableCell>
                    {new Date(admin.created_at).toLocaleDateString()}
                  </TableCell>
                  <TableCell>
                    {#if admin.id !== current_admin.id}
                      <Button
                        variant="ghost"
                        size="sm"
                        on:click={() => deleteAdmin(admin.id)}
                      >
                        Delete
                      </Button>
                    {:else}
                      <span class="text-sm text-gray-500">Current admin</span>
                    {/if}
                  </TableCell>
                </TableRow>
              {/each}
            </TableBody>
          </Table>
        </div>
      </Card>
    </div>
  {/snippet}
</AdminLayout>
```

**Step 3: Test in browser**

Visit: http://localhost:3000/admin/admins
Expected: Admins list with "Add Admin" button

**Step 4: Test create admin**

Click "Add Admin", fill form, submit
Expected: New admin created, dialog closes

**Step 5: Commit**

```bash
git add app/frontend/pages/admin/admins/Index.svelte
git commit -m "feat: migrate Admin Admins Index to shadcn-svelte"
```

### Task 24: Migrate Admin Sessions New (Sign In)

**Files:**
- Modify: `app/frontend/pages/admin/sessions/New.svelte`

**Step 1: Read current admin sign in component**

Run: `cat app/frontend/pages/admin/sessions/New.svelte`

**Step 2: Replace with shadcn-svelte components**

Replace the entire file with:

```svelte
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

        <form on:submit|preventDefault={handleSubmit} class="space-y-4">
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
```

**Step 3: Test in browser**

Visit: http://localhost:3000/admin/session/new
Expected: Admin sign-in page with dark background, card layout

**Step 4: Test sign in**

Enter admin credentials and submit
Expected: Signs in successfully

**Step 5: Commit**

```bash
git add app/frontend/pages/admin/sessions/New.svelte
git commit -m "feat: migrate Admin Sign In to shadcn-svelte"
```

### Task 25: Migrate App.svelte (Main Dashboard)

**Files:**
- Modify: `app/frontend/pages/App.svelte`

**Step 1: Read current App component**

Run: `cat app/frontend/pages/App.svelte`

**Step 2: Replace with shadcn-svelte components**

Replace the entire file with:

```svelte
<script>
  import Header from '../components/Header.svelte'
  import { Card, CardContent, CardDescription, CardHeader, CardTitle } from '$lib/components/ui/card'
  import { Alert, AlertDescription } from '$lib/components/ui/alert'

  let { user, account, impersonating, flash } = $props()
</script>

<div class="min-h-screen bg-gray-50">
  <Header {user} {account} {impersonating} />

  <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
    {#if flash?.notice}
      <Alert class="mb-6">
        <AlertDescription>{flash.notice}</AlertDescription>
      </Alert>
    {/if}

    <div class="space-y-6">
      <div>
        <h1 class="text-3xl font-bold text-gray-900">Dashboard</h1>
        <p class="text-gray-600 mt-2">Welcome back, {user.name || user.email}!</p>
      </div>

      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
        <Card>
          <CardHeader>
            <CardTitle>Getting Started</CardTitle>
            <CardDescription>Learn how to use the platform</CardDescription>
          </CardHeader>
          <CardContent>
            <p class="text-sm text-gray-600">
              Check out our documentation to get started with building your SaaS application.
            </p>
          </CardContent>
        </Card>

        <Card>
          <CardHeader>
            <CardTitle>Your Account</CardTitle>
            <CardDescription>{account.name}</CardDescription>
          </CardHeader>
          <CardContent>
            <p class="text-sm text-gray-600">
              Manage your account settings and team members from the settings page.
            </p>
          </CardContent>
        </Card>

        <Card>
          <CardHeader>
            <CardTitle>Quick Actions</CardTitle>
            <CardDescription>Common tasks</CardDescription>
          </CardHeader>
          <CardContent class="space-y-2">
            <a href="/settings/team" class="block text-sm text-blue-600 hover:text-blue-800">
              Invite team members →
            </a>
            <a href="/settings/billing" class="block text-sm text-blue-600 hover:text-blue-800">
              Manage billing →
            </a>
            <a href="/settings/profile" class="block text-sm text-blue-600 hover:text-blue-800">
              Update profile →
            </a>
          </CardContent>
        </Card>
      </div>
    </div>
  </div>
</div>
```

**Step 3: Test in browser**

Visit: http://localhost:3000/app
Expected: Dashboard with welcome message, 3 cards

**Step 4: Commit**

```bash
git add app/frontend/pages/App.svelte
git commit -m "feat: migrate App dashboard to shadcn-svelte"
```

---

## Final Steps

### Task 26: Run Full Test Suite

**Step 1: Run all Rails tests**

Run: `rails test`
Expected: All 196 tests pass

**Step 2: Verify no regressions**

If any tests fail, investigate and fix before proceeding.

### Task 27: Manual Browser Testing

**Step 1: Test authentication flow**

1. Visit http://localhost:3000/
2. Enter email, receive magic link
3. Click link, sign in
Expected: All pages styled with shadcn

**Step 2: Test all settings pages**

Visit each: /settings/profile, /settings/account, /settings/notifications, /settings/team, /settings/billing
Expected: All pages render correctly with shadcn components

**Step 3: Test admin panel**

1. Sign in to admin panel
2. Visit all admin pages
Expected: All admin pages styled correctly

### Task 28: Final Commit and Merge Preparation

**Step 1: Ensure all changes committed**

Run: `git status`
Expected: Working tree clean

**Step 2: Review commit history**

Run: `git log --oneline feature/ui-shadcn-migration`
Expected: See all 25+ commits organized by wave

**Step 3: Push branch**

Run: `git push -u origin feature/ui-shadcn-migration`

**Step 4: Create pull request**

Use: `gh pr create --title "UI Migration to shadcn-svelte" --body "Complete migration from PicoCSS to shadcn-svelte component library across all 17 Svelte components."`

---

## Summary

This plan migrates the entire UI from PicoCSS to shadcn-svelte in 5 waves:
- Wave 0: Foundation (remove PicoCSS, install shadcn)
- Wave 1: Auth pages (2 components)
- Wave 2: Layouts (6 components)
- Wave 3: Settings pages (5 components)
- Wave 4: Admin pages (7 components)

Each task includes:
- Exact file paths
- Complete code replacements
- Browser testing instructions
- Git commits

Total estimated time: 8-12 hours
Total components migrated: 17
Total commits: 25+
