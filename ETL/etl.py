import csv, datetime, pathlib, decimal
ROOT=pathlib.Path(__file__).resolve().parents[1]
S=ROOT/'Sources'; O=ROOT/'PowerBI'; O.mkdir(exist_ok=True)
def read(n):
 with (S/(n+'.csv')).open(encoding='utf-8',newline='') as f: return list(csv.DictReader(f))
def save(n,rows,fields):
 with (O/(n+'.csv')).open('w',encoding='utf-8',newline='') as f:
  w=csv.DictWriter(f,fieldnames=fields);w.writeheader();w.writerows(rows)
keys={}
for n,k in [('DimProduit','ProduitID'),('DimClient','ClientID'),('DimMagasin','MagasinID'),('DimCanal','CanalID')]:
 r=read(n); r=[{a:b.strip() for a,b in x.items()} for x in r]; keys[k]={int(x[k]) for x in r}; assert len(keys[k])==len(r);save(n,r,list(r[0]))
d=datetime.date(2024,1,1); end=datetime.date(2026,12,1); calendar=[]
while d<end:
 calendar.append(dict(DateID=int(d.strftime('%Y%m%d')),DateISO=d.isoformat(),Annee=d.year,Trimestre=(d.month-1)//3+1,Mois=d.month));d+=datetime.timedelta(days=1)
save('DimTemps',calendar,list(calendar[0])); valid_dates={x['DateID'] for x in calendar}
seen=set(); facts=[]; rejects=[]
for x in read('Ventes'):
 try:
  i=int(x['LigneID']); assert i not in seen,'Doublon'; date=int(datetime.date.fromisoformat(x['DateVente']).strftime('%Y%m%d')); assert date in valid_dates,'Date hors periode'
  for k,v in keys.items(): assert int(x[k]) in v,'Cle inconnue'
  q=int(x['Quantite']); prix=decimal.Decimal(x['PrixUnitaire']); cout=decimal.Decimal(x['CoutUnitaire']); assert q>0 and prix>=0 and cout>=0,'Mesure invalide'
  facts.append(dict(LigneID=i,CommandeID=int(x['CommandeID']),DateID=date,**{k:int(x[k]) for k in keys},Quantite=q,MontantVente=q*prix,CoutTotal=q*cout));seen.add(i)
 except (ValueError,AssertionError,decimal.InvalidOperation) as e: rejects.append(dict(LigneID=x['LigneID'],Motif=str(e)))
save('FactVentes',facts,list(facts[0]));save('Rejets',rejects,['LigneID','Motif']);print(f'{len(facts)} lignes chargees, {len(rejects)} rejets')
