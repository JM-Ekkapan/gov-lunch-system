
import { useEffect, useState } from 'react';
import { supabase } from '../utils/supabase';
export default function Home(){
  const [docs,setDocs]=useState([]);
  useEffect(()=>{ supabase.from('documents').select('*').then(r=>setDocs(r.data||[]));},[]);
  return (<div style={{padding:20,color:'#EDEDED',background:'#0B0E14',minHeight:'100vh'}}>
    <h1>Dashboard</h1>
    <ul>{docs.map((d:any)=><li key={d.id}>{d.title} - {d.status}</li>)}</ul>
  </div>);
}
