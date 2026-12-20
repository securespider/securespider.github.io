---
layout: resume
stylesheet: /assets/resume.css
title: Vincent Pang – AI Engineer
image: /images/vincent-pang.webp
description: Vincent Pang is an AI engineer in Singapore working on computer vision, multimodal models and generative AI. Read about his engineering decisions and experience.
intro: >-
  I work on computer vision and generative AI at the Ministry of Defence in Singapore. One aspect of my work that I particularly enjoy is evaluating how the models perform when people actually use them.
---

<nav class="contents" aria-label="On this page">
  <a href="#work">Experience</a>
  <a href="#engineering">Engineering notes</a>
  <a href="#study">Education</a>
  <a href="#about">About me</a>
</nav>

<section id="work">
  <h2>Experience</h2>
  {% assign experience = site.content | where: 'title', 'Experience' | first %}
  {% for role in experience.content %}
  <article>
    <div class="line">
      <h3>{{ role.title | escape }}</h3>
      <span class="date">{{ role.caption | escape }}</span>
    </div>
    <div class="employer">{{ role.sub_title | escape }}</div>
    <p>{{ role.overview | escape }}</p>
  </article>
  {% endfor %}
</section>

<section id="engineering" class="notes">
  <h2>Engineering notes</h2>
  <article>
    <h3>What I learnt from leading a computer vision project</h3>
    <p>This was my first AI project where I worked directly with the people who would be using the application. In gathering their requirements, I learnt to first understand how they carried out the task and which steps took up most of their time. This shaped how we evaluated the application. While we used macro F1 to compare the models, we also measured how long users took to complete the task and how often they got it right.</p>
    <p>I also learnt how to architect a full-stack application using containers. We served the model using NVIDIA Triton Inference Server, with a Flask API, a PostgreSQL database and a Streamlit interface. By separating model serving from the rest of the application, we could swap models without restarting the entire application.</p>
    <p>As the team lead, I planned our Agile sprints and coordinated the team’s work with the stakeholders’ timelines. One of my main takeaways was how much of the project timeline depended on work outside of development, from reviewing the literature and agreeing on requirements to arranging user evaluations and writing the final report.</p>
  </article>
  <article>
    <h3>One multimodal model or several specialised models?</h3>
    <p>One of the considerations in this project was whether to use a specialised model for each step of the task. While this allowed us to select the most suitable model for each step, we would also have to deploy and maintain each model separately.</p>
    <p>I served a vision-language model using vLLM and initially gave it the entire task in a single zero-shot prompt. When the final answer was wrong, it was difficult to determine which step had contributed to the error. I subsequently split the prompt into several steps, using the same model throughout.</p>
    <p>Compared with the zero-shot baseline, we saw an improvement in recall on one of the tasks we evaluated. In this case, we could isolate the errors at each step without having to maintain several models. I subsequently used DSPy with GEPA to optimise the prompts.</p>
  </article>
  <article>
    <h3>Building a full-stack application around a language model</h3>
    <p>I modified an open-source project that used a text-based large language model (LLM) to generate structured output. The challenge was that even if the content was correct, a formatting error could prevent the next program from processing it. I added a validation step and gave the model one attempt to correct any errors before passing the output on.</p>
    <p>I designed the full-stack application to run in five containers on Kubernetes, with high availability in mind. The Next.js frontend communicated with a Flask backend running on Gunicorn. I integrated Keycloak for authentication and Redis for job queueing, with MinIO as the object store and MongoDB as the document database.</p>
    <p>In benchmarking the application with users in my organisation, we found that it reduced preparation time by 60%. The distinction between generation time and preparation time was important to us. A quicker first draft would be of little use if the user spent the time saved correcting it.</p>
  </article>
</section>

<section id="study">
  <h2>Education</h2>
  {% assign education = site.content | where: 'title', 'Education' | first %}
  {% for degree in education.content %}
  <article>
    <div class="line"><h3>{{ degree.title | escape }}</h3><span class="date">{{ degree.caption | escape }}</span></div>
    <p>{{ degree.description | escape }}</p>
  </article>
  {% endfor %}
  <article>
    <h3>Studying a deep tech start-up in Stockholm</h3>
    <p>While interning at TeraSi in Stockholm in 2024, I wrote a case study on how the company could scale its manufacturing.</p>
    <p>One of the considerations was whether to manufacture the components in-house or to outsource production. While outsourcing could reduce the need to invest in equipment, the decision also depended on the market TeraSi was entering. For example, a company producing small batches of highly specialised components could compete on the precision of its manufacturing. In this case, the very process it was considering outsourcing could be its competitive advantage.</p>
  </article>
</section>

<section id="about">
  <h2>A little bit more about me</h2>
  <p>I tried quite a few sports while staying in Raffles Hall at NUS. Softball was one of my favourites, and I played for the hall in the Inter-Hall Games.</p>
  <p>These days, I’m training for the half marathon at the upcoming 2XU Singapore Compression Run.</p>
  <p>I also enjoy scuba diving. So far, I’ve dived in Malapascua in the Philippines, Sipadan in Malaysia and Bali in Indonesia.</p>
  <figure>
    <img src="{{ '/images/softball.webp' | relative_url }}" alt="Softball players in green and red jerseys posing together on the field at NUS" width="1280" height="960" loading="lazy">
    <figcaption>Inter-Hall Games · Raffles Hall softball</figcaption>
  </figure>
</section>
