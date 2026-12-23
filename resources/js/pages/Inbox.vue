<script setup lang="ts">
import { Head, router } from '@inertiajs/vue3';
import {
    Check,
    CheckCircle2,
    ChevronLeft,
    ChevronRight,
    Mail,
    Reply,
    Trash2,
    X,
} from 'lucide-vue-next';
import { computed, ref } from 'vue';

interface Message {
    id: number;
    name: string;
    email: string;
    message: string;
    is_read: boolean;
    created_at: string;
}

const props = defineProps<{
    messages: Message[];
}>();

const PER_PAGE = 10;
const currentPage = ref(1);
const expandedIds = ref<number[]>([]);
const confirmingDeleteId = ref<number | null>(null);
const feedbackMessage = ref<string | null>(null);
let feedbackTimer: ReturnType<typeof setTimeout> | null = null;

const showFeedback = (msg: string) => {
    feedbackMessage.value = msg;
    if (feedbackTimer) clearTimeout(feedbackTimer);
    feedbackTimer = setTimeout(() => {
        feedbackMessage.value = null;
    }, 4000);
};

const totalCount = computed(() => props.messages.length);
const readCount = computed(
    () => props.messages.filter((m) => m.is_read).length,
);
const unreadCount = computed(() => totalCount.value - readCount.value);

const totalPages = computed(() =>
    Math.max(1, Math.ceil(props.messages.length / PER_PAGE)),
);

const paginatedMessages = computed(() => {
    const safePage = Math.min(currentPage.value, totalPages.value);
    const start = (safePage - 1) * PER_PAGE;
    return props.messages.slice(start, start + PER_PAGE);
});

const goToPage = (page: number) => {
    if (page < 1 || page > totalPages.value) return;
    currentPage.value = page;
};

const markAsRead = (msg: Message, silent = false) => {
    if (msg.is_read) return;
    router.patch(
        `/messages/${msg.id}/read`,
        {},
        {
            preserveScroll: true,
            onSuccess: () => {
                if (!silent) showFeedback('Message marked as read.');
            },
        },
    );
};

const toggleExpand = (msg: Message) => {
    if (expandedIds.value.includes(msg.id)) {
        expandedIds.value = expandedIds.value.filter((id) => id !== msg.id);
    } else {
        expandedIds.value.push(msg.id);
        if (!msg.is_read) {
            markAsRead(msg, true);
        }
    }
};

const isExpanded = (id: number) => expandedIds.value.includes(id);

const isLongMessage = (text: string) =>
    text.length > 180 || text.split('\n').length > 3;

const confirmDelete = (id: number) => {
    confirmingDeleteId.value = id;
};

const cancelDelete = () => {
    confirmingDeleteId.value = null;
};

const deleteMessage = (id: number) => {
    router.delete(`/messages/${id}`, {
        preserveScroll: true,
        onSuccess: () => {
            confirmingDeleteId.value = null;
            if (currentPage.value > totalPages.value) {
                currentPage.value = totalPages.value;
            }
            showFeedback('Message deleted.');
        },
    });
};

const formatFullDate = (dateStr: string) => {
    const d = new Date(dateStr);
    if (Number.isNaN(d.getTime())) return dateStr;
    return d.toLocaleString('en-US', {
        month: 'short',
        day: 'numeric',
        year: 'numeric',
        hour: 'numeric',
        minute: '2-digit',
    });
};

const formatRelativeTime = (dateStr: string) => {
    const d = new Date(dateStr);
    if (Number.isNaN(d.getTime())) return dateStr;
    const diffSeconds = Math.floor((Date.now() - d.getTime()) / 1000);
    if (diffSeconds < 60) return 'Just now';
    const diffMinutes = Math.floor(diffSeconds / 60);
    if (diffMinutes < 60)
        return `${diffMinutes} min${diffMinutes === 1 ? '' : 's'} ago`;
    const diffHours = Math.floor(diffMinutes / 60);
    if (diffHours < 24)
        return `${diffHours} hour${diffHours === 1 ? '' : 's'} ago`;
    const diffDays = Math.floor(diffHours / 24);
    if (diffDays < 30)
        return `${diffDays} day${diffDays === 1 ? '' : 's'} ago`;
    return formatFullDate(dateStr);
};

const getMailtoHref = (msg: Message) => {
    const subject = encodeURIComponent(`Re: Message from ${msg.name}`);
    return `mailto:${msg.email}?subject=${subject}`;
};
</script>

<template>
    <Head title="Inbox" />

    <div class="mx-auto w-full max-w-7xl px-4 py-8 sm:px-6 lg:px-8">
        <!-- Consistent Page Header -->
        <div
            class="mb-8 flex flex-col gap-4 border-b border-neutral-200 pb-6 sm:flex-row sm:items-end sm:justify-between dark:border-neutral-800"
        >
            <div>
                <h1
                    class="text-2xl font-bold tracking-tight text-neutral-900 sm:text-3xl dark:text-white"
                >
                    Inbox
                </h1>
                <p
                    class="mt-1.5 text-sm text-neutral-600 dark:text-neutral-300"
                >
                    Messages submitted through your portfolio contact form.
                </p>
            </div>

            <!-- Count Chips -->
            <div class="flex flex-wrap items-center gap-2 text-xs font-medium">
                <span
                    class="rounded-full bg-neutral-100 px-3 py-1 text-neutral-800 ring-1 ring-inset ring-neutral-300 dark:bg-neutral-800 dark:text-neutral-200 dark:ring-neutral-700"
                >
                    Total: {{ totalCount }}
                </span>
                <span
                    class="rounded-full bg-emerald-50 px-3 py-1 text-emerald-800 ring-1 ring-inset ring-emerald-600/20 dark:bg-emerald-500/15 dark:text-emerald-300 dark:ring-emerald-500/30"
                >
                    Unread: {{ unreadCount }}
                </span>
                <span
                    class="rounded-full bg-neutral-100 px-3 py-1 text-neutral-700 ring-1 ring-inset ring-neutral-300 dark:bg-neutral-900 dark:text-neutral-300 dark:ring-neutral-700"
                >
                    Read: {{ readCount }}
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

        <!-- Empty State -->
        <div
            v-if="messages.length === 0"
            class="rounded-2xl border border-dashed border-neutral-300 bg-white p-14 text-center dark:border-neutral-700 dark:bg-neutral-900/40"
        >
            <Mail
                class="mx-auto mb-3 h-8 w-8 text-neutral-400 dark:text-neutral-500"
            />
            <p class="text-base font-medium text-neutral-900 dark:text-white">
                No messages yet
            </p>
            <p class="mt-1 text-sm text-neutral-600 dark:text-neutral-300">
                When visitors send a message from your portfolio, it will appear
                here.
            </p>
        </div>

        <!-- Messages List -->
        <div v-else class="space-y-4">
            <article
                v-for="msg in paginatedMessages"
                :key="msg.id"
                class="rounded-2xl border p-5 transition"
                :class="
                    msg.is_read
                        ? 'border-neutral-200 bg-neutral-50/70 dark:border-neutral-800 dark:bg-neutral-900/40'
                        : 'border-emerald-500/40 bg-white shadow-sm dark:border-emerald-500/40 dark:bg-neutral-900/80'
                "
            >
                <div
                    class="flex flex-col gap-3 sm:flex-row sm:items-start sm:justify-between"
                >
                    <div class="min-w-0 flex-1 space-y-2">
                        <div class="flex flex-wrap items-center gap-2.5">
                            <!-- Unread Green Dot -->
                            <span
                                v-if="!msg.is_read"
                                class="h-2.5 w-2.5 shrink-0 rounded-full bg-emerald-500"
                                aria-label="Unread message"
                                title="Unread"
                            />
                            <h2
                                class="text-base"
                                :class="
                                    msg.is_read
                                        ? 'font-medium text-neutral-700 dark:text-neutral-300'
                                        : 'font-bold text-neutral-900 dark:text-white'
                                "
                            >
                                {{ msg.name }}
                            </h2>
                            <a
                                :href="`mailto:${msg.email}`"
                                class="truncate text-xs text-neutral-600 hover:text-emerald-700 hover:underline dark:text-neutral-400 dark:hover:text-emerald-400"
                            >
                                {{ msg.email }}
                            </a>
                        </div>

                        <!-- Message Body (Clamped to 3 lines) -->
                        <p
                            class="text-sm leading-relaxed whitespace-pre-line"
                            :class="[
                                !isExpanded(msg.id) && 'line-clamp-3',
                                msg.is_read
                                    ? 'text-neutral-600 dark:text-neutral-400'
                                    : 'text-neutral-800 dark:text-neutral-200',
                            ]"
                        >
                            {{ msg.message }}
                        </p>

                        <button
                            v-if="isLongMessage(msg.message)"
                            type="button"
                            @click="toggleExpand(msg)"
                            class="cursor-pointer text-xs font-semibold text-emerald-700 hover:underline focus-visible:outline-2 focus-visible:outline-emerald-500 dark:text-emerald-400"
                        >
                            {{ isExpanded(msg.id) ? 'Show less' : 'Read more' }}
                        </button>
                    </div>

                    <!-- Relative Timestamp -->
                    <time
                        :datetime="msg.created_at"
                        :title="formatFullDate(msg.created_at)"
                        class="shrink-0 text-xs font-medium text-neutral-600 dark:text-neutral-300"
                    >
                        {{ formatRelativeTime(msg.created_at) }}
                    </time>
                </div>

                <!-- Actions Row -->
                <div
                    class="mt-4 flex flex-wrap items-center justify-between gap-2 border-t border-neutral-200/80 pt-3 dark:border-neutral-800"
                >
                    <div class="flex flex-wrap items-center gap-2">
                        <a
                            :href="getMailtoHref(msg)"
                            class="inline-flex items-center gap-1.5 rounded-md border border-neutral-300 bg-white px-3 py-1.5 text-xs font-medium text-neutral-800 transition hover:bg-neutral-100 focus-visible:outline-2 focus-visible:outline-emerald-500 dark:border-neutral-700 dark:bg-neutral-800 dark:text-neutral-100 dark:hover:bg-neutral-700"
                        >
                            <Reply class="h-3.5 w-3.5" />
                            Reply
                        </a>

                        <button
                            v-if="!msg.is_read"
                            type="button"
                            @click="markAsRead(msg)"
                            class="inline-flex cursor-pointer items-center gap-1.5 rounded-md border border-emerald-200 bg-emerald-50 px-3 py-1.5 text-xs font-medium text-emerald-800 transition hover:bg-emerald-100 focus-visible:outline-2 focus-visible:outline-emerald-500 dark:border-emerald-500/30 dark:bg-emerald-500/10 dark:text-emerald-300 dark:hover:bg-emerald-500/20"
                        >
                            <Check class="h-3.5 w-3.5" />
                            Mark as read
                        </button>
                        <span
                            v-else
                            class="inline-flex items-center gap-1 px-2 text-xs text-neutral-500 dark:text-neutral-400"
                        >
                            <Check class="h-3.5 w-3.5" />
                            Read
                        </span>
                    </div>

                    <!-- Inline Delete Confirmation -->
                    <div class="flex items-center gap-2">
                        <template v-if="confirmingDeleteId === msg.id">
                            <span
                                class="text-xs font-medium text-red-700 dark:text-red-400"
                            >
                                Delete this message?
                            </span>
                            <button
                                type="button"
                                @click="deleteMessage(msg.id)"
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
                        <button
                            v-else
                            type="button"
                            @click="confirmDelete(msg.id)"
                            :aria-label="`Delete message from ${msg.name}`"
                            class="inline-flex cursor-pointer items-center gap-1 rounded-md border border-red-200 bg-red-50 px-3 py-1.5 text-xs font-medium text-red-700 transition hover:bg-red-100 focus-visible:outline-2 focus-visible:outline-red-500 dark:border-red-500/30 dark:bg-red-500/10 dark:text-red-400 dark:hover:bg-red-500/20"
                        >
                            <Trash2 class="h-3.5 w-3.5" />
                            Delete
                        </button>
                    </div>
                </div>
            </article>

            <!-- Pagination -->
            <div
                v-if="totalPages > 1"
                class="flex items-center justify-between pt-4"
            >
                <p class="text-xs text-neutral-600 dark:text-neutral-300">
                    Page {{ currentPage }} of {{ totalPages }}
                </p>
                <div class="flex items-center gap-2">
                    <button
                        type="button"
                        @click="goToPage(currentPage - 1)"
                        :disabled="currentPage === 1"
                        aria-label="Previous page"
                        class="inline-flex cursor-pointer items-center gap-1 rounded-md border border-neutral-300 bg-white px-3 py-1.5 text-xs font-medium text-neutral-700 transition hover:bg-neutral-100 focus-visible:outline-2 focus-visible:outline-emerald-500 disabled:cursor-not-allowed disabled:opacity-40 dark:border-neutral-700 dark:bg-neutral-900 dark:text-neutral-200 dark:hover:bg-neutral-800"
                    >
                        <ChevronLeft class="h-3.5 w-3.5" />
                        Prev
                    </button>
                    <button
                        type="button"
                        @click="goToPage(currentPage + 1)"
                        :disabled="currentPage === totalPages"
                        aria-label="Next page"
                        class="inline-flex cursor-pointer items-center gap-1 rounded-md border border-neutral-300 bg-white px-3 py-1.5 text-xs font-medium text-neutral-700 transition hover:bg-neutral-100 focus-visible:outline-2 focus-visible:outline-emerald-500 disabled:cursor-not-allowed disabled:opacity-40 dark:border-neutral-700 dark:bg-neutral-900 dark:text-neutral-200 dark:hover:bg-neutral-800"
                    >
                        Next
                        <ChevronRight class="h-3.5 w-3.5" />
                    </button>
                </div>
            </div>
        </div>
    </div>
</template>