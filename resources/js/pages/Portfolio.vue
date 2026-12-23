<script setup lang="ts">
import { Head, Link, useForm } from '@inertiajs/vue3';
import {
    ArrowUpRight,
    Code2,
    Database,
    Mail,
    Moon,
    Palette,
    Server,
    Sun,
} from 'lucide-vue-next';
import { useAppearance } from '@/composables/useAppearance';

const { appearance, updateAppearance } = useAppearance();

const toggleTheme = () => {
    const isCurrentlyDark =
        appearance.value === 'dark' ||
        (appearance.value === 'system' &&
            window.matchMedia('(prefers-color-scheme: dark)').matches);

    updateAppearance(isCurrentlyDark ? 'light' : 'dark');
};

interface Project {
    id: number;
    title: string;
    description: string;
    category: string;
    project_url: string | null;
    created_at: string;
}

defineProps<{
    projects: Project[];
    ownerAvatar: string;
}>();

const skillGroups = [
    {
        title: 'Backend & Data',
        icon: Server,
        items: [
            'Laravel & PHP',
            'Python',
            'Flask',
            'C',
            'PostgreSQL',
            'MySQL / SQLite',
            'Database Design',
        ],
    },
    {
        title: 'Frontend',
        icon: Code2,
        items: [
            'Vue.js & Inertia.js',
            'React.js',
            'HTML, CSS & Tailwind CSS',
            'TypeScript',
        ],
    },
    {
        title: 'Design & UX',
        icon: Palette,
        items: [
            'UI/UX Prototyping (Figma)',
            'HCI & WCAG Accessibility Audits',
            'Usability Testing (SUS)',
        ],
    },
];

const contactForm = useForm({
    name: '',
    email: '',
    message: '',
});

const submitContact = () => {
    contactForm.post('/contact', {
        preserveScroll: true,
        onSuccess: () => contactForm.reset(),
    });
};
</script>

<template>
    <Head title="Jhon Lee Emboy — Portfolio" />

    <div
        class="relative min-h-screen overflow-x-hidden bg-neutral-50 text-neutral-900 transition-colors dark:bg-neutral-950 dark:text-neutral-100"
    >
        <!-- Animated Background -->
        <div
            class="pointer-events-none fixed inset-0 z-0 overflow-hidden"
            aria-hidden="true"
        >
            <!-- Subtle Dot Grid -->
            <div
                class="absolute inset-0 bg-[radial-gradient(#d4d4d4_1px,transparent_1px)] [background-size:24px_24px] opacity-50 dark:bg-[radial-gradient(#2a2a2a_1px,transparent_1px)] dark:opacity-70"
            />

            <!-- Drifting Emerald Glow Orb 1 -->
            <div
                class="animate-blob absolute -top-32 -left-32 h-[28rem] w-[28rem] rounded-full bg-emerald-400/20 blur-3xl dark:bg-emerald-500/20 motion-reduce:animate-none"
            />

            <!-- Drifting Teal Glow Orb 2 -->
            <div
                class="animate-blob animation-delay-2000 absolute top-1/3 -right-32 h-[26rem] w-[26rem] rounded-full bg-teal-400/15 blur-3xl dark:bg-teal-500/15 motion-reduce:animate-none"
            />

            <!-- Drifting Emerald Glow Orb 3 -->
            <div
                class="animate-blob animation-delay-4000 absolute -bottom-32 left-1/3 h-96 w-96 rounded-full bg-emerald-300/15 blur-3xl dark:bg-emerald-600/15 motion-reduce:animate-none"
            />
        </div>

        <!-- Navbar -->
        <header
            class="sticky top-0 z-20 border-b border-neutral-200/80 bg-white/80 backdrop-blur-md dark:border-neutral-800/80 dark:bg-neutral-950/80"
        >
            <div
                class="mx-auto flex max-w-6xl items-center justify-between px-6 py-4"
            >
                <a
                    href="#top"
                    class="rounded-sm text-lg font-semibold tracking-tight text-neutral-900 focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-emerald-500 dark:text-white"
                >
                    Jhon Lee Emboy
                </a>
                <nav
                    class="flex items-center gap-4 text-sm text-neutral-700 sm:gap-6 dark:text-neutral-200"
                    aria-label="Primary navigation"
                >
                    <a
                        href="#about"
                        class="hidden rounded-sm transition hover:text-emerald-600 focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-emerald-500 sm:inline dark:hover:text-emerald-400"
                    >
                        About
                    </a>
                    <a
                        href="#skills"
                        class="hidden rounded-sm transition hover:text-emerald-600 focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-emerald-500 sm:inline dark:hover:text-emerald-400"
                    >
                        Skills
                    </a>
                    <a
                        href="#projects"
                        class="hidden rounded-sm transition hover:text-emerald-600 focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-emerald-500 sm:inline dark:hover:text-emerald-400"
                    >
                        Projects
                    </a>
                    <a
                        href="#contact"
                        class="hidden rounded-sm transition hover:text-emerald-600 focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-emerald-500 sm:inline dark:hover:text-emerald-400"
                    >
                        Contact
                    </a>
                    <button
                        @click="toggleTheme"
                        type="button"
                        aria-label="Toggle light and dark mode"
                        class="inline-flex cursor-pointer items-center gap-1.5 rounded-md border border-neutral-300 bg-white/90 px-2.5 py-1.5 text-xs font-medium text-neutral-800 transition hover:bg-neutral-100 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-emerald-500 dark:border-neutral-700 dark:bg-neutral-900/90 dark:text-neutral-100 dark:hover:bg-neutral-800"
                    >
                        <Sun class="hidden h-3.5 w-3.5 text-amber-400 dark:block" />
                        <Moon class="block h-3.5 w-3.5 text-neutral-700 dark:hidden" />
                        <span class="hidden dark:inline">Light</span>
                        <span class="inline dark:hidden">Dark</span>
                    </button>
                    <Link
                        href="/dashboard"
                        class="rounded-md border border-neutral-300 bg-neutral-100/90 px-3 py-1.5 text-xs font-medium text-neutral-900 transition hover:bg-neutral-200 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-emerald-500 dark:border-neutral-700 dark:bg-transparent dark:text-white dark:hover:bg-neutral-800"
                    >
                        Admin Login
                    </Link>
                </nav>
            </div>
        </header>

        <main id="top" class="relative z-10 mx-auto max-w-6xl px-6">
            <!-- Hero / Profile -->
            <section
                class="flex flex-col-reverse items-start gap-10 py-20 sm:flex-row sm:items-center sm:justify-between sm:py-28"
            >
                <div class="max-w-2xl space-y-5">
                    <p
                        class="text-sm font-semibold text-emerald-700 dark:text-emerald-400"
                    >
                        Information Systems Student • Caraga State University
                    </p>
                    <h1
                        class="text-4xl font-bold tracking-tight text-neutral-900 sm:text-5xl dark:text-white"
                    >
                        Hi, I'm Jhon Lee Emboy.
                    </h1>
                    <p style="text-align: justify;"
                        class="text-base leading-relaxed text-neutral-700 sm:text-lg dark:text-neutral-200"
                    >
                        I build practical, user-centered web applications and management systems that solve real-world problems. From intuitive interfaces to database design and backend development, I focus on creating solutions that are functional, reliable, and easy to use.
                    </p>

                    <!-- Hero CTA Buttons -->
                    <div class="flex flex-wrap items-center gap-3 pt-2">
                        <a
                            href="#projects"
                            class="inline-flex items-center justify-center rounded-lg bg-emerald-600 px-5 py-2.5 text-sm font-semibold text-white shadow-sm transition hover:bg-emerald-500 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-emerald-500"
                        >
                            View Projects
                        </a>
                        <a
                            href="#contact"
                            class="inline-flex items-center justify-center rounded-lg border border-neutral-300 bg-white/90 px-5 py-2.5 text-sm font-semibold text-neutral-900 shadow-sm transition hover:border-emerald-500/60 hover:bg-neutral-100 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-emerald-500 dark:border-neutral-700 dark:bg-neutral-900/70 dark:text-white dark:hover:border-emerald-500/60 dark:hover:bg-neutral-800"
                        >
                            Contact Me
                        </a>
                    </div>
                </div>

                <img
                    :src="ownerAvatar"
                    alt="Portrait photo of Jhon Lee Emboy smiling in formal attire"
                    class="h-44 w-44 shrink-0 rounded-full border-4 border-emerald-500/30 object-cover shadow-xl ring-4 ring-emerald-500/10 sm:h-56 sm:w-56"
                />
            </section>

            <hr class="border-neutral-200/80 dark:border-neutral-800/80" />

            <!-- About Section -->
            <section id="about" class="py-20">
                <div class="grid gap-8 md:grid-cols-12 md:items-start">
                    <div class="md:col-span-4">
                        <h2
                            class="text-2xl font-semibold tracking-tight text-neutral-900 dark:text-white"
                        >
                            About Me
                        </h2>
                        <p
                            class="mt-2 text-sm text-neutral-600 dark:text-neutral-300"
                        >
                            A quick look at my background, interests, and goals.
                        </p>
                    </div>
                    <div
                        class="space-y-4 rounded-2xl border border-neutral-200/80 bg-white/80 p-6 text-sm leading-relaxed text-neutral-700 shadow-sm backdrop-blur-sm sm:text-base md:col-span-8 dark:border-neutral-800/80 dark:bg-neutral-900/60 dark:text-neutral-200"
                    >
                        <p style="text-align: justify;">
                            I'm an Information Systems student at Caraga State University in Butuan City, with a strong interest in web development, system design, and technology-driven solutions. I enjoy turning ideas into functional applications, from designing user interfaces and structuring databases to developing backend systems and APIs.
                        </p>
                        <p style="text-align: justify;">
                            Through my academic projects, I've gained experience building management systems, point-of-sale applications, and community-focused solutions. I also enjoy exploring UI/UX design in Figma and continuously improving my development skills.
                        </p>
                        <p style="text-align: justify;" >My goal is to become a well-rounded full-stack developer who creates meaningful, reliable, and user-friendly software that makes everyday tasks easier.</p>
                    </div>
                </div>
            </section>

            <hr class="border-neutral-200/80 dark:border-neutral-800/80" />

            <!-- Grouped Skills -->
            <section id="skills" class="space-y-8 py-20">
                <div>
                    <h2
                        class="text-2xl font-semibold tracking-tight text-neutral-900 dark:text-white"
                    >
                        Skills & Technologies
                    </h2>
                    <p
                        class="mt-2 text-sm text-neutral-600 dark:text-neutral-300"
                    >
                        Tools and technologies I work with across backend,
                        frontend, and design.
                    </p>
                </div>

                <div class="grid gap-6 md:grid-cols-3">
                    <div
                        v-for="group in skillGroups"
                        :key="group.title"
                        class="rounded-2xl border border-neutral-200/80 bg-white/80 p-6 shadow-sm backdrop-blur-sm transition hover:border-emerald-500/40 dark:border-neutral-800/80 dark:bg-neutral-900/60 dark:hover:border-emerald-500/40"
                    >
                        <div class="mb-4 flex items-center gap-2.5">
                            <div
                                class="flex h-9 w-9 items-center justify-center rounded-lg bg-emerald-500/15 text-emerald-700 ring-1 ring-inset ring-emerald-500/25 dark:text-emerald-400"
                            >
                                <component :is="group.icon" class="h-4 w-4" />
                            </div>
                            <h3
                                class="text-sm font-semibold tracking-wide text-neutral-900 uppercase dark:text-white"
                            >
                                {{ group.title }}
                            </h3>
                        </div>

                        <div class="flex flex-wrap gap-2">
                            <span
                                v-for="item in group.items"
                                :key="item"
                                class="inline-flex items-center gap-1.5 rounded-full border border-neutral-200 bg-neutral-50 px-3 py-1.5 text-xs font-medium text-neutral-800 transition hover:-translate-y-0.5 hover:border-emerald-500/50 hover:bg-emerald-50 hover:text-emerald-800 dark:border-neutral-700 dark:bg-neutral-950/70 dark:text-neutral-200 dark:hover:border-emerald-500/50 dark:hover:bg-emerald-500/10 dark:hover:text-emerald-300"
                            >
                                <Database
                                    v-if="item === 'PostgreSQL'"
                                    class="h-3 w-3 text-emerald-600 dark:text-emerald-400"
                                />
                                {{ item }}
                            </span>
                        </div>
                    </div>
                </div>
            </section>

            <hr class="border-neutral-200/80 dark:border-neutral-800/80" />

            <!-- Projects -->
            <section id="projects" class="space-y-8 py-24">
                <div class="flex items-end justify-between">
                    <div>
                        <h2
                            class="text-2xl font-semibold tracking-tight text-neutral-900 dark:text-white"
                        >
                            Featured Projects
                        </h2>
                        <p
                            class="mt-2 text-sm text-neutral-600 dark:text-neutral-300"
                        >
                            A selection of systems and applications I have built.
                        </p>
                    </div>
                    <span
                        class="text-sm font-medium text-neutral-600 dark:text-neutral-300"
                    >
                        {{ projects.length }}
                        {{ projects.length === 1 ? 'project' : 'projects' }}
                    </span>
                </div>

                <div
                    v-if="projects.length === 0"
                    class="rounded-2xl border border-dashed border-neutral-300 bg-white/75 p-10 text-center text-sm text-neutral-600 backdrop-blur-sm dark:border-neutral-800 dark:bg-neutral-900/40 dark:text-neutral-300"
                >
                    No projects have been published yet.
                </div>

                <div
                    v-else
                    class="grid grid-cols-1 gap-6 sm:grid-cols-2 lg:grid-cols-3"
                >
                    <article
                        v-for="project in projects"
                        :key="project.id"
                        class="group flex flex-col justify-between rounded-2xl border border-neutral-200/80 bg-white/80 p-6 shadow-sm backdrop-blur-sm transition duration-200 hover:-translate-y-1 hover:border-emerald-500/50 hover:shadow-md dark:border-neutral-800/80 dark:bg-neutral-900/60 dark:hover:border-emerald-500/50"
                    >
                        <div class="space-y-3">
                            <span
                                class="inline-block rounded-full bg-emerald-50 px-2.5 py-0.5 text-xs font-medium text-emerald-800 ring-1 ring-inset ring-emerald-600/20 dark:bg-emerald-500/15 dark:text-emerald-300 dark:ring-emerald-500/30"
                            >
                                {{ project.category }}
                            </span>
                            <h3
                                class="text-lg font-semibold text-neutral-900 transition group-hover:text-emerald-700 dark:text-white dark:group-hover:text-emerald-400"
                            >
                                {{ project.title }}
                            </h3>
                            <p
                                class="line-clamp-2 text-sm leading-relaxed text-neutral-700 dark:text-neutral-300"
                            >
                                {{ project.description }}
                            </p>
                        </div>

                        <div
                            class="mt-6 border-t border-neutral-200/80 pt-4 dark:border-neutral-800/80"
                        >
                            <a
                                v-if="project.project_url"
                                :href="project.project_url"
                                target="_blank"
                                rel="noopener noreferrer"
                                class="inline-flex items-center gap-1 rounded-sm text-sm font-medium text-emerald-700 transition hover:text-emerald-600 hover:underline focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-emerald-500 dark:text-emerald-400 dark:hover:text-emerald-300"
                            >
                                View project
                                <ArrowUpRight class="h-4 w-4" />
                            </a>
                            <span
                                v-else
                                class="text-xs text-neutral-500 dark:text-neutral-400"
                            >
                                No external link provided
                            </span>
                        </div>
                    </article>
                </div>
            </section>

            <hr class="border-neutral-200/80 dark:border-neutral-800/80" />

            <!-- Contact Form -->
            <section id="contact" class="max-w-xl space-y-6 py-24">
                <div>
                    <h2
                        class="text-2xl font-semibold tracking-tight text-neutral-900 dark:text-white"
                    >
                        Get in Touch
                    </h2>
                    <p
                        class="mt-2 text-sm text-neutral-600 dark:text-neutral-300"
                    >
                        Have a project idea or question? Send me a message
                        directly.
                    </p>
                </div>

                <form
                    @submit.prevent="submitContact"
                    class="space-y-4 rounded-2xl border border-neutral-200/80 bg-white/80 p-6 shadow-sm backdrop-blur-sm dark:border-neutral-800/80 dark:bg-neutral-900/60"
                >
                    <div>
                        <label
                            for="contact-name"
                            class="block text-sm font-medium text-neutral-800 dark:text-neutral-200"
                        >
                            Name
                        </label>
                        <input
                            id="contact-name"
                            v-model="contactForm.name"
                            type="text"
                            class="mt-1 w-full rounded-lg border border-neutral-300 bg-white/90 px-3 py-2 text-sm text-neutral-900 placeholder:text-neutral-400 focus:border-emerald-500 focus:outline-none focus-visible:ring-2 focus-visible:ring-emerald-500/30 dark:border-neutral-700 dark:bg-neutral-950/90 dark:text-white dark:placeholder:text-neutral-500"
                            placeholder="Your name"
                        />
                        <p
                            v-if="contactForm.errors.name"
                            class="mt-1 text-xs text-red-600 dark:text-red-400"
                        >
                            {{ contactForm.errors.name }}
                        </p>
                    </div>

                    <div>
                        <label
                            for="contact-email"
                            class="block text-sm font-medium text-neutral-800 dark:text-neutral-200"
                        >
                            Email
                        </label>
                        <input
                            id="contact-email"
                            v-model="contactForm.email"
                            type="email"
                            class="mt-1 w-full rounded-lg border border-neutral-300 bg-white/90 px-3 py-2 text-sm text-neutral-900 placeholder:text-neutral-400 focus:border-emerald-500 focus:outline-none focus-visible:ring-2 focus-visible:ring-emerald-500/30 dark:border-neutral-700 dark:bg-neutral-950/90 dark:text-white dark:placeholder:text-neutral-500"
                            placeholder="you@example.com"
                        />
                        <p
                            v-if="contactForm.errors.email"
                            class="mt-1 text-xs text-red-600 dark:text-red-400"
                        >
                            {{ contactForm.errors.email }}
                        </p>
                    </div>

                    <div>
                        <label
                            for="contact-message"
                            class="block text-sm font-medium text-neutral-800 dark:text-neutral-200"
                        >
                            Message
                        </label>
                        <textarea
                            id="contact-message"
                            v-model="contactForm.message"
                            rows="4"
                            class="mt-1 w-full rounded-lg border border-neutral-300 bg-white/90 px-3 py-2 text-sm text-neutral-900 placeholder:text-neutral-400 focus:border-emerald-500 focus:outline-none focus-visible:ring-2 focus-visible:ring-emerald-500/30 dark:border-neutral-700 dark:bg-neutral-950/90 dark:text-white dark:placeholder:text-neutral-500"
                            placeholder="Write your message..."
                        ></textarea>
                        <p
                            v-if="contactForm.errors.message"
                            class="mt-1 text-xs text-red-600 dark:text-red-400"
                        >
                            {{ contactForm.errors.message }}
                        </p>
                    </div>

                    <button
                        type="submit"
                        :disabled="contactForm.processing"
                        class="w-full cursor-pointer rounded-lg bg-emerald-600 px-4 py-2.5 text-sm font-semibold text-white transition hover:bg-emerald-500 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-emerald-500 disabled:opacity-50"
                    >
                        {{ contactForm.processing ? 'Sending...' : 'Send Message' }}
                    </button>

                    <p
                        v-if="($page.props.flash as { success?: string })?.success"
                        class="text-sm font-medium text-emerald-700 dark:text-emerald-400"
                    >
                        {{ ($page.props.flash as { success?: string })?.success }}
                    </p>
                </form>
            </section>
        </main>

        <!-- Footer -->
        <footer
            class="relative z-10 border-t border-neutral-200/80 bg-white/60 py-10 backdrop-blur-sm dark:border-neutral-800/80 dark:bg-neutral-950/60"
        >
            <div
                class="mx-auto flex max-w-6xl flex-col items-center justify-between gap-4 px-6 text-sm text-neutral-600 sm:flex-row dark:text-neutral-300"
            >
                <div class="space-y-1 text-center sm:text-left">
                    <p class="font-medium text-neutral-900 dark:text-white">
                        © {{ new Date().getFullYear() }} Jhon Lee Emboy
                    </p>
                    <p class="text-xs text-neutral-600 dark:text-neutral-400">
                        Built with Laravel, Vue 3, Inertia.js & Tailwind CSS
                    </p>
                </div>

                <div class="flex flex-wrap items-center justify-center gap-5 text-xs">
                    <a
                        href="mailto:jhonlee.emboy@gmail.com"
                        class="inline-flex items-center gap-1.5 rounded-sm transition hover:text-emerald-600 focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-emerald-500 dark:hover:text-emerald-400"
                    >
                        <Mail class="h-3.5 w-3.5" />
                        jhonlee.emboy@gmail.com
                    </a>
                    <a
                        href="#about"
                        class="rounded-sm transition hover:text-emerald-600 focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-emerald-500 dark:hover:text-emerald-400"
                    >
                        About
                    </a>
                    <a
                        href="#skills"
                        class="rounded-sm transition hover:text-emerald-600 focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-emerald-500 dark:hover:text-emerald-400"
                    >
                        Skills
                    </a>
                    <a
                        href="#projects"
                        class="rounded-sm transition hover:text-emerald-600 focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-emerald-500 dark:hover:text-emerald-400"
                    >
                        Projects
                    </a>
                    <a
                        href="#contact"
                        class="rounded-sm transition hover:text-emerald-600 focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-emerald-500 dark:hover:text-emerald-400"
                    >
                        Contact
                    </a>
                </div>
            </div>
        </footer>
    </div>
</template>

<style scoped>
@keyframes blob {
    0%,
    100% {
        transform: translate(0px, 0px) scale(1);
    }
    33% {
        transform: translate(35px, -40px) scale(1.08);
    }
    66% {
        transform: translate(-25px, 25px) scale(0.95);
    }
}

.animate-blob {
    animation: blob 18s ease-in-out infinite;
}

.animation-delay-2000 {
    animation-delay: 2s;
}

.animation-delay-4000 {
    animation-delay: 4s;
}

@media (prefers-reduced-motion: reduce) {
    .animate-blob {
        animation: none;
    }
}
</style>