

setwd("")

data1=read.table("gene_outcome.txt",header = T,sep = "\t")
data2=read.table("gene_imc.txt",header = T,sep = "\t")
data3=read.table("imc_out.txt",header = T,sep = "\t")
md2=merge(data2,data3,by="id")


md2$beta_all=data1$beta


md2$beta1=md2$b.x



md2$beta2=md2$b.y


md2$beta12=md2$beta1*md2$beta2


md2$beta_dir=md2$beta_all-md2$beta12

md2$se=sqrt(md2$b.x^2*md2$se.x^2+md2$b.y^2*md2$se.y^2)



#Z
md2$Z=md2$beta12/md2$se

#p
md2$P=2*pnorm(q=abs(md2$Z), lower.tail=FALSE)

#####95%可信区间
md2$lci=md2$beta12-1.96*md2$se

md2$uci=md2$beta12+1.96*md2$se

#中介效应所占的比例
md2$beta12_p=md2$beta12/md2$beta_all
md2$lci_p=md2$lci/md2$beta_all
md2$uci_p=md2$uci/md2$beta_all

write.table(md2,"mediation effect.txt",sep = "\t",quote = F,row.names = F)

