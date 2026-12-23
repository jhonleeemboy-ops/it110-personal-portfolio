<script setup lang="ts">
import { Head, router, useForm } from '@inertiajs/vue3';
import {
    ArrowUpRight,
    Calendar,
    CheckCircle2,
    Pencil,
    Plus,
    Search,
    Trash2,
    X,
} from 'lucide-vue-next';
import { computed, ref } from 'vue';

interface Project {
    id: number;
    title: string;
    description: string;
    category: string;
    project_url: string | null;
    created_at: string;
}

const props = defineProps<{
    projects: Project[];
}>();

const categoryOptions = ['Web System', 'UI/UX', 'Mobile', 'Other'];
const MAX_DESCRIPTION_LENGTH = 500;

const searchQuery = ref('');
const editingId = ref<number | null>(null);
const confirmingDeleteId = ref<number | null>(null);
const feedbackMessage = ref<string | null>(null);
let feedbackTimer: ReturnType<typeof setTimeout> | null = null;

const showFeedback = (message: string) => {
    feedbackMessage.value = message;
    if (feedbackTimer) clearTimeout(feedbackTimer);
    feedbackTimer = setTimeout(() => {
        feedbackMessage.value = null;
    }, 4000);
};

const form = useForm({
    title: '',
    category: 'Web System',
    description: '',
    project_url: '',
});

const isEditing = computed(() => editingId.value !== null);

const descriptionLength = computed(() => form.description.length);

const filteredProjects = computed(() => {
    const q = searchQuery.value.trim().toLowerCase();
    if (!q) return props.projects;
    return props.projects.filter(
        (p) =>
            p.title.toLowerCase().includes(q) ||
            p.category.toLowerCase().includes(q) ||
            p.description.toLowerCase().includes(q),
    );
});

const startEdit = (project: Project) => {
    editingId.value = project.id;
    confirmingDeleteId.value = null;
    form.clearErrors();
    form.title = project.title;
    form.category = categoryOptions.includes(project.category)
        ? project.category
        : 'Other';
    form.description = project.description;
    form.project_url = project.project_url ?? '';
    window.scrollTo({ top: 0, behavior: 'smooth' });
};

const cancelEdit = () => {
    editingId.value = null;
    form.reset();
    form.category = 'Web System';
    form.clearErrors();
};

const submitForm = () => {
    if (isEditing.value && editingId.value !== null) {
        form.put(`/projects/${editingId.value}`, {
            preserveScroll: true,
            onSuccess: () => {
                cancelEdit();
                showFeedback('Project updated.');
            },
        });
    } else {
        form.post('/projects', {
            preserveScroll: true,
            onSuccess: () => {
                form.reset();
                form.category = 'Web System';
                showFeedback('Project saved.');
            },
        });
    }
};

const confirmDelete = (id: number) => {
    confirmingDeleteId.value = id;
};

const cancelDelete = () => {
    confirmingDeleteId.value = null;
};

const deleteProject = (id: number) => {
    router.delete(`/projects/${id}`, {
        preserveScroll: true,
        onSuccess: () => {
            if (editingId.value === id) cancelEdit();
            confirmingDeleteId.value = null;
            showFeedback('Project deleted.');
        },
    });
};

const formatDate = (dateStr: string) => {
    if (!dateStr) return '—';
    const d = new Date(dateStr);
    if (Number.isNaN(d.getTime())) return dateStr;
    return d.toLocaleDateString('en-US', {
        month: 'short',
        day: 'numeric',
        year: 'numeric',
    });
};
</script>

<template>
    <Head title="Manage Projects" />

    <div class="mx-auto w-full max-w-7xl px-4 py-8 sm:px-6 lg:px-8">
        <!-- Consistent Page Header -->
        <div
            class="mb-8 flex flex-col gap-4 border-b border-neutral-200 pb-6 sm:flex-row sm:items-end sm:justify-between dark:border-neutral-800"
        >
            <div>
                <h1
                    class="text-2xl font-bold tracking-tight text-neutral-900 sm:text-3xl dark:text-white"
                >
                    Manage Projects
                </h1>
                <p
                    class="mt-1.5 text-sm text-neutral-600 dark:text-neutral-300"
                >
                    Add, edit, and organize the projects displayed on your
                    public portfolio.
                </p>
            </div>

            <div class="flex items-center gap-2 text-xs font-medium">
                <span
                    class="rounded-full bg-emerald-50 px-3 py-1 text-emerald-800 ring-1 ring-inset ring-emerald-600/20 dark:bg-emerald-500/15 dark:text-emerald-300 dark:ring-emerald-500/30"
                >
                    Total: {{ projects.length }}
                </span>
            </div>
        </div>

        <!-- Action Feedback Banner -->
        <div
            v-if="feedbackMessage"
            role="status"
            aria-live="polite"
            class="mb-6 flex items-center justify-between rounded-xl border border-emerald-200 bg-emerald-50 px-4 py-3 text-sm font-medium text-emerald-800 dark:border-emerald-500/30 dark:bg-emerald-500/10 dark:text-emerald-300"
        >
            <div class="flex items-center gap-2">
                <CheckCircle2 class="h-4 w-4 shrink-0" />
                <span>{{ feedbackMessage }}</span>
            </div>
            <button
                type="button"
                @click="feedbackMessage = null"
                aria-label="Dismiss notification"
                class="rounded p-1 hover:bg-emerald-100 focus-visible:outline-2 focus-visible:outline-emerald-500 dark:hover:bg-emerald-500/20"
            >
                <X class="h-4 w-4" />
            </button>
        </div>

        <!-- Main Layout: Form + List -->
        <div class="grid grid-cols-1 gap-8 lg:grid-cols-12">
            <!-- Add / Edit Form -->
            <section class="lg:col-span-5">
                <div
                    class="rounded-2xl border p-6 shadow-sm transition-colors"
                    :class="
                        isEditing
                            ? 'border-emerald-500/60 bg-emerald-50/30 dark:border-emerald-500/50 dark:bg-emerald-950/20'
                            : 'border-neutral-200 bg-white dark:border-neutral-800 dark:bg-neutral-900/60'
                    "
                >
                    <div class="mb-5 flex items-center justify-between">
                        <h2
                            class="flex items-center gap-2 text-lg font-semibold text-neutral-900 dark:text-white"
                        >
                            <Pencil
                                v-if="isEditing"
                                class="h-4 w-4 text-emerald-600 dark:text-emerald-400"
                            />
                            <Plus
                                v-else
                                class="h-4 w-4 text-emerald-600 dark:text-emerald-400"
                            />
                            {{ isEditing ? 'Edit Project' : 'Add Project' }}
                        </h2>
                        <button
                            v-if="isEditing"
                            type="button"
                            @click="cancelEdit"
                            class="text-xs font-medium text-neutral-600 underline-offset-4 hover:text-neutral-900 hover:underline focus-visible:outline-2 focus-visible:outline-emerald-500 dark:text-neutral-300 dark:hover:text-white"
                        >
                            Cancel
                        </button>
                    </div>

                    <form @submit.prevent="submitForm" class="space-y-4">
                        <!-- Title & Category side-by-side on desktop -->
                        <div class="grid grid-cols-1 gap-4 sm:grid-cols-2">
                            <div>
                                <label
                                    for="project-title"
                                    class="block text-sm font-medium text-neutral-800 dark:text-neutral-200"
                                >
                                    Title
                                </label>
                                <input
                                    id="project-title"
                                    v-model="form.title"
                                    type="text"
                                    placeholder="e.g. Sales Forecasting System"
                                    class="mt-1 w-full rounded-lg border bg-white px-3 py-2 text-sm text-neutral-900 placeholder:text-neutral-500 focus:outline-none focus-visible:ring-2 dark:bg-neutral-950 dark:text-white dark:placeholder:text-neutral-400"
                                    :class="
                                        form.errors.title
                                            ? 'border-red-500 focus-visible:ring-red-500/40'
                                            : 'border-neutral-300 focus:border-emerald-500 focus-visible:ring-emerald-500/30 dark:border-neutral-700'
                                    "
                                />
                                <p
                                    v-if="form.errors.title"
                                    class="mt-1 text-xs font-medium text-red-600 dark:text-red-400"
                                >
                                    {{ form.errors.title }}
                                </p>
                            </div>

                            <div>
                                <label
                                    for="project-category"
                                    class="block text-sm font-medium text-neutral-800 dark:text-neutral-200"
                                >
                                    Category
                                </label>
                                <select
                                    id="project-category"
                                    v-model="form.category"
                                    class="mt-1 w-full rounded-lg border bg-white px-3 py-2 text-sm text-neutral-900 focus:outline-none focus-visible:ring-2 dark:bg-neutral-950 dark:text-white"
                                    :class="
                                        form.errors.category
                                            ? 'border-red-500 focus-visible:ring-red-500/40'
                                            : 'border-neutral-300 focus:border-emerald-500 focus-visible:ring-emerald-500/30 dark:border-neutral-700'
                                    "
                                >
                                    <option
                                        v-for="cat in categoryOptions"
                                        :key="cat"
                                        :value="cat"
                                    >
                                        {{ cat }}
                                    </option>
                                </select>
                                <p
                                    v-if="form.errors.category"
                                    class="mt-1 text-xs font-medium text-red-600 dark:text-red-400"
                                >
                                    {{ form.errors.category }}
                                </p>
                            </div>
                        </div>

                        <!-- Description with character counter -->
                        <div>
                            <label
                                for="project-description"
                                class="block text-sm font-medium text-neutral-800 dark:text-neutral-200"
                            >
                                Description
                            </label>
                            <textarea
                                id="project-description"
                                v-model="form.description"
                                rows="4"
                                :maxlength="MAX_DESCRIPTION_LENGTH"
                                placeholder="Briefly describe what this project does and the tools used..."
                                class="mt-1 w-full rounded-lg border bg-white px-3 py-2 text-sm text-neutral-900 placeholder:text-neutral-500 focus:outline-none focus-visible:ring-2 dark:bg-neutral-950 dark:text-white dark:placeholder:text-neutral-400"
                                :class="
                                    form.errors.description
                                        ? 'border-red-500 focus-visible:ring-red-500/40'
                                        : 'border-neutral-300 focus:border-emerald-500 focus-visible:ring-emerald-500/30 dark:border-neutral-700'
                                "
                            ></textarea>
                            <div
                                class="mt-1 flex items-center justify-between gap-2"
                            >
                                <p
                                    v-if="form.errors.description"
                                    class="text-xs font-medium text-red-600 dark:text-red-400"
                                >
                                    {{ form.errors.description }}
                                </p>
                                <span
                                    v-else
                                    class="text-xs text-neutral-500 dark:text-neutral-400"
                                >
                                    Shown clamped to 2 lines on cards.
                                </span>
                                <span
                                    class="shrink-0 text-xs font-medium"
                                    :class="
                                        descriptionLength >=
                                        MAX_DESCRIPTION_LENGTH
                                            ? 'text-red-600 dark:text-red-400'
                                            : 'text-neutral-600 dark:text-neutral-300'
                                    "
                                >
                                    {{ descriptionLength }} /
                                    {{ MAX_DESCRIPTION_LENGTH }}
                                </span>
                            </div>
                        </div>

                        <!-- Project URL -->
                        <div>
                            <label
                                for="project-url"
                                class="block text-sm font-medium text-neutral-800 dark:text-neutral-200"
                            >
                                Project URL
                                <span
                                    class="font-normal text-neutral-500 dark:text-neutral-400"
                                >
                                    (optional)
                                </span>
                            </label>
                            <input
                                id="project-url"
                                v-model="form.project_url"
                                type="url"
                                placeholder="https://github.com/..."
                                class="mt-1 w-full rounded-lg border bg-white px-3 py-2 text-sm text-neutral-900 placeholder:text-neutral-500 focus:outline-none focus-visible:ring-2 dark:bg-neutral-950 dark:text-white dark:placeholder:text-neutral-400"
                                :class="
                                    form.errors.project_url
                                        ? 'border-red-500 focus-visible:ring-red-500/40'
                                        : 'border-neutral-300 focus:border-emerald-500 focus-visible:ring-emerald-500/30 dark:border-neutral-700'
                                "
                            />
                            <p
                                v-if="form.errors.project_url"
                                class="mt-1 text-xs font-medium text-red-600 dark:text-red-400"
                            >
                                {{ form.errors.project_url }}
                            </p>
                        </div>

                        <!-- Submit & Cancel -->
                        <div class="flex flex-wrap items-center gap-3 pt-2">
                            <button
                                type="submit"
                                :disabled="form.processing"
                                class="flex-1 cursor-pointer rounded-lg bg-emerald-600 px-4 py-2.5 text-sm font-semibold text-white transition hover:bg-emerald-500 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-emerald-500 disabled:opacity-50"
                            >
                                {{
                                    form.processing
                                        ? isEditing
                                            ? 'Updating...'
                                            : 'Saving...'
                                        : isEditing
                                          ? 'Update Project'
                                          : 'Save Project'
                                }}
                            </button>
                            <button
                                v-if="isEditing"
                                type="button"
                                @click="cancelEdit"
                                class="cursor-pointer rounded-lg border border-neutral-300 bg-white px-4 py-2.5 text-sm font-medium text-neutral-700 transition hover:bg-neutral-100 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-emerald-500 dark:border-neutral-700 dark:bg-neutral-900 dark:text-neutral-200 dark:hover:bg-neutral-800"
                            >
                                Cancel
                            </button>
                        </div>
                    </form>
                </div>
            </section>

            <!-- Project List -->
            <section class="space-y-4 lg:col-span-7">
                <!-- Search Bar -->
                <div class="relative">
                    <Search
                        class="pointer-events-none absolute top-1/2 left-3.5 h-4 w-4 -translate-y-1/2 text-neutral-500 dark:text-neutral-400"
                    />
                    <input
                        v-model="searchQuery"
                        type="search"
                        aria-label="Search projects"
                        placeholder="Search by title, category, or description..."
                        class="w-full rounded-xl border border-neutral-300 bg-white py-2.5 pr-4 pl-10 text-sm text-neutral-900 placeholder:text-neutral-500 focus:border-emerald-500 focus:outline-none focus-visible:ring-2 focus-visible:ring-emerald-500/30 dark:border-neutral-700 dark:bg-neutral-900/60 dark:text-white dark:placeholder:text-neutral-400"
                    />
                </div>

                <!-- Empty State: No projects at all -->
                <div
                    v-if="projects.length === 0"
                    class="rounded-2xl border border-dashed border-neutral-300 bg-white p-12 text-center dark:border-neutral-700 dark:bg-neutral-900/40"
                >
                    <p
                        class="text-base font-medium text-neutral-900 dark:text-white"
                    >
                        No projects yet. Add your first one.
                    </p>
                    <p
                        class="mt-1 text-sm text-neutral-600 dark:text-neutral-300"
                    >
                        Use the form to showcase your work on your public
                        portfolio.
                    </p>
                </div>

                <!-- Empty State: Search returned no matches -->
                <div
                    v-else-if="filteredProjects.length === 0"
                    class="rounded-2xl border border-dashed border-neutral-300 bg-white p-10 text-center dark:border-neutral-700 dark:bg-neutral-900/40"
                >
                    <p
                        class="text-sm font-medium text-neutral-900 dark:text-white"
                    >
                        No results found for "{{ searchQuery }}"
                    </p>
                    <button
                        type="button"
                        @click="searchQuery = ''"
                        class="mt-3 text-xs font-semibold text-emerald-700 hover:underline focus-visible:outline-2 focus-visible:outline-emerald-500 dark:text-emerald-400"
                    >
                        Clear search
                    </button>
                </div>

                <!-- Project Cards -->
                <div v-else class="space-y-4">
                    <article
                        v-for="project in filteredProjects"
                        :key="project.id"
                        class="rounded-2xl border p-5 shadow-sm transition"
                        :class="
                            editingId === project.id
                                ? 'border-emerald-500 bg-emerald-50/40 ring-2 ring-emerald-500/30 dark:border-emerald-500 dark:bg-emerald-950/25'
                                : 'border-neutral-200 bg-white hover:border-emerald-500/40 dark:border-neutral-800 dark:bg-neutral-900/60 dark:hover:border-emerald-500/40'
                        "
                    >
                        <div
                            class="flex flex-col gap-3 sm:flex-row sm:items-start sm:justify-between"
                        >
                            <div class="min-w-0 flex-1 space-y-2">
                                <div class="flex flex-wrap items-center gap-2">
                                    <span
                                        class="rounded-full bg-emerald-50 px-2.5 py-0.5 text-xs font-medium text-emerald-800 ring-1 ring-inset ring-emerald-600/20 dark:bg-emerald-500/15 dark:text-emerald-300 dark:ring-emerald-500/30"
                                    >
                                        {{ project.category }}
                                    </span>
                                    <span
                                        v-if="editingId === project.id"
                                        class="rounded-full bg-emerald-600 px-2 py-0.5 text-[11px] font-semibold text-white"
                                    >
                                        Editing
                                    </span>
                                    <span
                                        class="inline-flex items-center gap-1 text-xs text-neutral-600 dark:text-neutral-300"
                                    >
                                        <Calendar class="h-3 w-3" />
                                        {{ formatDate(project.created_at) }}
                                    </span>
                                </div>

                                <h3
                                    class="text-base font-semibold text-neutral-900 dark:text-white"
                                >
                                    {{ project.title }}
                                </h3>

                                <p
                                    class="line-clamp-2 text-sm leading-relaxed text-neutral-700 dark:text-neutral-300"
                                >
                                    {{ project.description }}
                                </p>

                                <a
                                    v-if="project.project_url"
                                    :href="project.project_url"
                                    target="_blank"
                                    rel="noopener noreferrer"
                                    class="inline-flex max-w-full items-center gap-1 truncate text-xs font-medium text-emerald-700 hover:underline focus-visible:outline-2 focus-visible:outline-emerald-500 dark:text-emerald-400"
                                >
                                    <span class="truncate">{{
                                        project.project_url
                                    }}</span>
                                    <ArrowUpRight class="h-3.5 w-3.5 shrink-0" />
                                </a>
                            </div>

                            <!-- Actions (Responsive, no overflow at 375px) -->
                            <div
                                class="flex shrink-0 flex-wrap items-center gap-2 border-t border-neutral-200 pt-3 sm:border-t-0 sm:pt-0 dark:border-neutral-800"
                            >
                                <template
                                    v-if="confirmingDeleteId === project.id"
                                >
                                    <span
                                        class="text-xs font-medium text-red-700 dark:text-red-400"
                                    >
                                        Delete this project?
                                    </span>
                                    <button
                                        type="button"
                                        @click="deleteProject(project.id)"
                                        class="cursor-pointer rounded-md bg-red-600 px-2.5 py-1.5 text-xs font-semibold text-white transition hover:bg-red-500 focus-visible:outline-2 focus-visible:outline-red-500"
                                    >
                                        Yes
                                    </button>
                                    <button
                                        type="button"
                                        @click="cancelDelete"
                                        class="cursor-pointer rounded-md border border-neutral-300 bg-white px-2.5 py-1.5 text-xs font-medium text-neutral-700 transition hover:bg-neutral-100 focus-visible:outline-2 focus-visible:outline-emerald-500 dark:border-neutral-700 dark:bg-neutral-800 dark:text-neutral-200"
                                    >
                                        Cancel
                                    </button>
                                </template>
                                <template v-else>
                                    <button
                                        type="button"
                                        @click="startEdit(project)"
                                        :aria-label="`Edit ${project.title}`"
                                        class="inline-flex cursor-pointer items-center gap-1 rounded-md border border-neutral-300 bg-white px-3 py-1.5 text-xs font-medium text-neutral-800 transition hover:bg-neutral-100 focus-visible:outline-2 focus-visible:outline-emerald-500 dark:border-neutral-700 dark:bg-neutral-800 dark:text-neutral-100 dark:hover:bg-neutral-700"
                                    >
                                        <Pencil class="h-3.5 w-3.5" />
                                        Edit
                                    </button>
                                    <button
                                        type="button"
                                        @click="confirmDelete(project.id)"
                                        :aria-label="`Delete ${project.title}`"
                                        class="inline-flex cursor-pointer items-center gap-1 rounded-md border border-red-200 bg-red-50 px-3 py-1.5 text-xs font-medium text-red-700 transition hover:bg-red-100 focus-visible:outline-2 focus-visible:outline-red-500 dark:border-red-500/30 dark:bg-red-500/10 dark:text-red-400 dark:hover:bg-red-500/20"
                                    >
                                        <Trash2 class="h-3.5 w-3.5" />
                                        Delete
                                    </button>
                                </template>
                            </div>
                        </div>
                    </article>
                </div>
            </section>
        </div>
    </div>
</template>