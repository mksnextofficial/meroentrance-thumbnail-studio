/* Original subject artwork; format is encoded by colour, shape and language. */
(function(root){
  'use strict';
  const subjects={
    'Mathematics':['math','Mathematics'],
    'Optional Mathematics':['optional-math','Optional<br>Mathematics'],
    'Science and Technology':['science','Science &<br>Technology'],
    'English Grammar':['english','English<br>Grammar'],
    'Nepali Grammar':['nepali','नेपाली<br>व्याकरण','ne'],
    'Social Studies (Nepali)':['social','सामाजिक<br>अध्ययन','ne'],
    'Computer Science':['computer','Computer<br>Science'],
    'Office Management and Account':['account','Office Management<br>& Account'],
    'हाम्रो सेरोफेरो':['serophero','हाम्रो<br>सेरोफेरो','ne']
  };
  const formats={
    reading:{key:'reading',label:'READING MATERIAL',language:'BOOK',description:'Subject book · Phone, tablet and smart board'},
    full:{key:'full',label:'FULL LESSON',language:'EN',description:'Full lesson · English'},
    'shorts-nepali':{key:'shorts-nepali',label:'नेपाली सर्ट्स',language:'ने',description:'Short recap · Nepali',lang:'ne'},
    'shorts-english':{key:'shorts-english',label:'ENGLISH SHORTS',language:'EN',description:'Short recap · English'}
  };
  const esc=value=>String(value??'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
  function info(course){
    if(/^https:\/\//.test(course.catalogue?.thumbnail_url||'')) return {key:course.catalogue.category||'custom',title:esc(course.subject),lang:'en',image:course.catalogue.thumbnail_url,format:formats[course.catalogue.format]||formats.full};
    const subject=subjects[course.subject];
    return {key:subject?.[0]||'general',title:subject?.[1]||esc(course.subject||'Explore & learn'),lang:subject?.[2]||'en',
      image:subject?`assets/img/subjects/${subject[0]}-v1.jpg`:'assets/img/learning/practice.jpg',
      format:formats[course.catalogue?.format]||{key:'mixed',label:'VIDEO LESSONS',language:'EN / ने',description:'English lessons and Nepali recaps'}};
  }
  function markup(course,options={}){
    const a=info(course),f=a.format,short=f.key.startsWith('shorts');
    return `<span class="subject-cover" data-subject-art="${a.key}" data-course-format="${f.key}">
      <span class="subject-scene"><img class="subject-illustration" src="${a.image}" width="960" height="540" alt="" loading="${options.eager?'eager':'lazy'}" fetchpriority="${options.priority?'high':'auto'}" decoding="async">
      <span class="subject-brand">MeroEntrance<span aria-hidden="true">●</span></span>
      <span class="subject-heading"><span class="subject-grade">${Number(course.class_level)>0?'CLASS '+esc(course.class_level):esc(course.catalogue?.category||'COURSE').toUpperCase()}</span><strong lang="${a.lang}">${a.title}</strong></span></span>
      <span class="subject-format" aria-label="${f.description}"><span class="format-device ${short?'portrait':'landscape'}" aria-hidden="true">${f.key==='reading'?'▤':'▶'}</span><strong${f.lang?' lang="'+f.lang+'"':''}>${f.label}</strong><span class="format-language"${f.lang?' lang="'+f.lang+'"':''}>${f.language}</span></span>
    </span>`;
  }
  // A failed decorative image must not obscure the readable subject cover.
  root.document?.addEventListener('error',event=>{
    const image=event.target;
    if(image?.classList?.contains('subject-illustration'))image.style.visibility='hidden';
  },true);
  const api={info,markup};root.ME_COURSE_ART=api;
  if(typeof module==='object'&&module.exports)module.exports=api;
})(typeof window==='object'?window:globalThis);
