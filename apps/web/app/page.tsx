"use client";
import { useEffect, useState } from "react";

const copy: Record<string, {tagline:string; chat:string; prompt:string; send:string; tools:string; status:string}> = {
  en:{tagline:"One intelligent workspace. Many possibilities.",chat:"Ask V-AI",prompt:"What would you like to get done?",send:"Create task",tools:"Capabilities",status:"Foundation preview"},
  bn:{tagline:"একটি বুদ্ধিমান কর্মক্ষেত্র। অসংখ্য সম্ভাবনা।",chat:"V-AI-কে জিজ্ঞাসা করুন",prompt:"আপনি কী করতে চান?",send:"টাস্ক তৈরি করুন",tools:"সক্ষমতা",status:"প্রাথমিক প্রিভিউ"},
  ar:{tagline:"مساحة عمل ذكية واحدة. إمكانيات عديدة.",chat:"اسأل V-AI",prompt:"ما الذي تريد إنجازه؟",send:"إنشاء مهمة",tools:"القدرات",status:"معاينة أولية"},
  es:{tagline:"Un espacio inteligente. Muchas posibilidades.",chat:"Pregunta a V-AI",prompt:"¿Qué te gustaría hacer?",send:"Crear tarea",tools:"Capacidades",status:"Vista previa"},
  fr:{tagline:"Un espace intelligent. De nombreuses possibilités.",chat:"Demandez à V-AI",prompt:"Que souhaitez-vous accomplir ?",send:"Créer une tâche",tools:"Capacités",status:"Aperçu"}
};
const capabilities = ["Document summary + audio","Infographic + diagram","Presentation + web page","Website + app builder","Music + song","Voiceover","Avatar video","Meeting notes","Logo + brand design","AI video + animation","Research + sources","Photo edit"];
export default function Home() {
  const [lang,setLang] = useState("en");
  const [prompt,setPrompt] = useState("");
  const [notice,setNotice] = useState("");
  useEffect(()=>{ const code=(navigator.language||"en").slice(0,2).toLowerCase(); setLang(copy[code]?code:"en"); },[]);
  const t=copy[lang];
  async function submit(){
    if(!prompt.trim()) return;
    try {
      const res=await fetch(process.env.NEXT_PUBLIC_VAI_API_URL || "http://localhost:8000/api/tasks",{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify({prompt,language:lang})});
      if(!res.ok) throw new Error("API unavailable");
      const data=await res.json(); setNotice("Task saved: "+data.id); setPrompt("");
    } catch { setNotice("API is not connected yet. Your request was not sent."); }
  }
  return <main className="shell" dir={lang==="ar"?"rtl":"ltr"}>
    <header><div className="brand"><span className="mark">V</span><span>V-AI</span></div><select aria-label="Language" value={lang} onChange={e=>setLang(e.target.value)}>{Object.keys(copy).map(k=><option key={k} value={k}>{({en:"English",bn:"বাংলা",ar:"العربية",es:"Español",fr:"Français"} as Record<string,string>)[k]}</option>)}</select></header>
    <section className="hero"><div className="eyebrow">YOUR AI WORKSPACE</div><h1>{t.chat}</h1><p>{t.tagline}</p><div className="composer"><textarea value={prompt} onChange={e=>setPrompt(e.target.value)} placeholder={t.prompt}/><button onClick={submit}>{t.send} ↗</button></div>{notice&&<small role="status">{notice}</small>}</section>
    <section className="section"><div className="sectionHead"><h2>{t.tools}</h2><span>{t.status}</span></div><div className="grid">{capabilities.map((x,i)=><article key={x}><span className="number">{String(i+1).padStart(2,"0")}</span><strong>{x}</strong><span className="planned">Coming in stages</span></article>)}</div></section>
    <footer>V-AI · Free-first · Multilingual-ready · Human approval for consequential actions</footer>
  </main>;
}
