<script setup lang="ts">
import { Head } from '@inertiajs/vue3';

type Project = {
    id: number;
    title: string;
    description: string;
    category: string;
    project_url: string | null;
};

defineProps<{ projects: Project[] }>();

const profile = {
    name: 'Jhon Lee Emboy',
    title: 'Aspiring Web Developer & IT Student',
    intro: 'I build responsive websites and business systems using modern web technologies.',
    goal: 'My career goal is to become a skilled and reliable software developer who creates practical, user-friendly, and efficient solutions to real-world problems.',
    tagline: 'Building practical solutions through technology and continuous learning.',
    photo: '/images/profile.jpg',
};

const aboutParagraphs = [
    'My name is Jhon Lee Emboy. I am an Information System student who is interested in web development and software development.',
    'I enjoy learning how websites and software systems are built. I am also interested in creating useful applications that can help solve real-world problems.',
];

const hobbies = ['Web development', 'Learning programming', 'Playing video games', 'Exploring new technologies'];

const goals = [
    'Become a skilled software developer',
    'Improve my web development skills',
    'Build useful and reliable software systems',
    'Continue learning new technologies',
];

const academic =
    'I am currently studying Information System. Through my studies, I have learned about programming, web development, databases, and software development.';

const skills = [
    { name: 'HTML', description: 'Building the structure of websites.' },
    { name: 'CSS', description: 'Styling and designing web pages.' },
    { name: 'JavaScript', description: 'Adding functionality to websites.' },
    { name: 'Python', description: 'Programming and developing applications.' },
    { name: 'PHP', description: 'Developing dynamic web applications.' },
    { name: 'MySQL', description: 'Managing and working with databases.' },
];
</script>

<template>
    <Head title="Jhon Lee Emboy | Portfolio" />

    <div class="portfolio">
        <nav class="nav">
            <a href="#home">Home</a>
            <a href="#about">About</a>
            <a href="#skills">Skills</a>
            <a href="#projects">Projects</a>
            <a href="/login">Owner Login</a>
        </nav>

        <header id="home" class="hero">
            <img :src="profile.photo" :alt="profile.name" class="avatar" />
            <div class="hero-text">
                <h1>Hi, I'm {{ profile.name }}</h1>
                <h2>{{ profile.title }}</h2>
                <p>{{ profile.intro }}</p>
                <p>{{ profile.goal }}</p>
                <p class="tagline">{{ profile.tagline }}</p>
                <a href="#about" class="button">Learn More</a>
            </div>
        </header>

        <section id="about" class="card about">
            <h2 class="section-title">About Me</h2>
            <p v-for="text in aboutParagraphs" :key="text">{{ text }}</p>

            <div class="two-col">
                <div>
                    <h3>My Hobbies and Interests</h3>
                    <ul>
                        <li v-for="item in hobbies" :key="item">{{ item }}</li>
                    </ul>
                </div>
                <div>
                    <h3>My Goals</h3>
                    <ul>
                        <li v-for="item in goals" :key="item">{{ item }}</li>
                    </ul>
                </div>
            </div>

            <h3>My Academic Background</h3>
            <p>{{ academic }}</p>
        </section>

        <section id="skills" class="section">
            <h2 class="section-title">My Skills</h2>
            <div class="grid">
                <article v-for="skill in skills" :key="skill.name" class="card">
                    <h3>{{ skill.name }}</h3>
                    <p>{{ skill.description }}</p>
                </article>
            </div>
        </section>

        <section id="projects" class="section">
            <h2 class="section-title">My Projects</h2>

            <p v-if="projects.length === 0" class="empty">No projects have been added yet.</p>

            <div class="grid">
                <article v-for="project in projects" :key="project.id" class="card">
                    <span class="badge">{{ project.category }}</span>
                    <h3>{{ project.title }}</h3>
                    <p>{{ project.description }}</p>
                    <a v-if="project.project_url" :href="project.project_url" target="_blank" rel="noopener" class="link">
                        View project
                    </a>
                </article>
            </div>
        </section>

        <footer class="footer">&copy; {{ new Date().getFullYear() }} {{ profile.name }}</footer>
    </div>
</template>

<style scoped>
.portfolio {
    min-height: 100vh;
    background: #fff;
    color: #000;
    font-family: 'Times New Roman', Times, serif;
    scroll-behavior: smooth;
}

.nav {
    position: sticky;
    top: 0;
    z-index: 10;
    display: flex;
    flex-wrap: wrap;
    justify-content: center;
    gap: 1.5rem;
    padding: 1.1rem 1rem;
    background: #000;
}
.nav a {
    color: #fff;
    text-decoration: none;
}
.nav a:hover {
    text-decoration: underline;
}

.hero {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 2rem;
    max-width: 800px;
    margin: 0 auto;
    padding: 4rem 1.25rem 3rem;
}
.avatar {
    width: 250px;
    height: 250px;
    border-radius: 50%;
    object-fit: cover;
}
.hero-text h1 {
    font-size: clamp(2rem, 5vw, 2.8rem);
    font-style: italic;
    font-weight: 700;
}
.hero-text h2 {
    margin: 0.5rem 0 1rem;
    font-size: clamp(1.2rem, 3vw, 1.6rem);
    font-style: italic;
    font-weight: 700;
}
.hero-text p {
    margin-bottom: 1rem;
    line-height: 1.7;
    font-size: 1.1rem;
}
.tagline {
    font-style: italic;
    font-weight: 700;
}

.button {
    display: inline-block;
    padding: 0.8rem 1.5rem;
    border-radius: 8px;
    background: #000;
    color: #fff;
    text-decoration: none;
}

.section {
    max-width: 1100px;
    margin: 0 auto;
    padding: 3.5rem 1.25rem;
}
.section-title {
    margin-bottom: 1.5rem;
    text-align: center;
    font-size: 1.8rem;
    font-style: italic;
    font-weight: 700;
}

.card {
    padding: 1.25rem 1.5rem;
    border: 1px solid #000;
    border-radius: 14px;
    background: #fff;
}
.card h3 {
    margin-bottom: 0.6rem;
    font-size: 1.2rem;
}
.card p {
    line-height: 1.6;
}

.about {
    max-width: 1000px;
    margin: 2rem auto;
    padding: 2rem 1.5rem;
}
.about p {
    margin-bottom: 1rem;
    line-height: 1.7;
}
.about h3 {
    margin: 1.5rem 0 0.5rem;
}
.about ul {
    padding-left: 1.5rem;
    line-height: 1.8;
}
.two-col {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
    gap: 1.5rem;
}

.grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
    gap: 1.25rem;
}

.badge {
    display: inline-block;
    margin-bottom: 0.6rem;
    padding: 0.15rem 0.7rem;
    border: 1px solid #000;
    border-radius: 999px;
    font-size: 0.85rem;
}
.link {
    display: inline-block;
    margin-top: 0.8rem;
    color: #000;
    font-weight: 700;
    text-decoration: underline;
}
.empty {
    text-align: center;
    opacity: 0.7;
}

.footer {
    padding: 2rem 1rem;
    text-align: center;
    background: #000;
    color: #fff;
}

@media (min-width: 768px) {
    .hero {
        align-items: flex-start;
    }
}
</style>