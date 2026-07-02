# Homework Project: Implementing GitOps with Gitea and ArgoCD in Kubernetes

### Braslasu Alexandru - 342C1

## Despre proiect

In cadrul proiectului am configurat un cluster Kubernetes, am instalat si integrat Gitea ca serviciu Git self-hosted si ArgoCD pentru continuous deployment, apoi am publicat si gestionat o aplicatie Nginx prin manifesturi Kubernetes si Helm Charts.

Proiectul include si implementarea unui liveness probe pentru monitorizarea bunei functionari a aplicatiei, demonstrand bune practici moderne de automatizare, observabilitate si infrastructura pentru crearea si dezvoltarea de aplicatii reale.

Obs! Proiectul a fost implementat in intregime, acoperind toate taskurile si cerintele corespunzatoare acestora.

## Structura proiectului

 - `Proposed Solution - alexandru.braslasu.pdf` contine solutia propusa de mine pentru indeplinirea tuturor cerintelor din tema, cuprinzand screenshot-uri si explicatii corespunzatoare pentru comenzile si implementarile din cadrul acestora
 - `scripts.sh` contine toate comenzile corespunzatoare pentru fiecare task in parte, insa nu pot fi rulate ca scripturi separate deoarece uneori necesita deschiderea si sincronizarea cu alte terminale sau citirea outputului unei comenzi pentru apelul alteia (de exemplu, atunci cand vrem sa aflam informatii despre diferite poduri)
 - `README.md` documentul de fata
 - `Screenshots` este directorul in care am salvat toate screenshot-urile pentru acest proiect, pentru fiecare task si respectiv cerinta in parte
 - `Manifests` cuprinde toate fisiere *`.yaml`* pe care le-am folosit in implementare:
    - *`application.yaml`* defineste aplicatia ce trebuie sa fie gestionata de argoCD, pointand catre repository-ul de gitea nginx-deployment si catre manifesturile din interiorul acestuia
    - *`cloud-courses-deployment.yaml`* contine deployment-ul corespunzator cloud-courses
    - *`cloud-courses-service.yaml`* contine serviciul corespunzator cloud-courses (pe portul 3000 asa cum este si in Dockerfile-ul aplicatiei cloud-courses)
    - *`nginx-deployments.yaml`* contine deployment-ul serverului nginx
    - *`nginx-service.yaml`* contine serviciul serverului nginx
    - *`nginx-config.yaml`* contine configuratia serverului nginx reverse-proxy prin care este definit faptul ca orice GET request ar veni la serverul de nginx il trimite catre aplicatia cloud-courses
    - *`cloud-courses-deployment-my-chart.yaml`* aflat in interiorul ~/my-chart/templates/, contine deployment-ul corespunzator cloud-courses cu cateva varlori parametrizate (image, url, base_url)
    - *`cloud-courses-service-my-chart.yaml`* aflat in interiorul ~/my-chart/templates/, contine serviciul corespunzator cloud-courses, insa nu am folosit si pentru acesta valori parametrizate
    - *`nginx-deployments-my-chart.yaml`* aflat in interiorul ~/my-chart/templates/, contine deployment-ul serverului nginx, insa nu am folosit si pentru acesta valori parametrizate
    - *`nginx-service-my-chart.yaml`* aflat in interiorul ~/my-chart/templates/, contine serviciul serverului nginx, insa nu am folosit si pentru acesta valori parametrizate
    - *`nginx-config-my-chart.yaml`* aflat in interiorul ~/my-chart/templates/, contine configuratia serverului nginx reverse-proxy prin care este definit faptul ca orice GET request ar veni la serverul de nginx il trimite catre aplicatia cloud-courses; a fost parametrizata valoarea pentru proxy_pass
    - *`values-my-chart.yaml`* aflat in interiorul ~/my-chart/, contine valorile corespunzatoare parametrizarilor facute; pot fi actualizate toate valorile parametrizate mult mai usor de aici
    - *`values.yaml`* fisier de configurare luat din documentatia oficiala pusa la dispozitie in cerinta (https://gitea.com/gitea/helm-gitea) folosit la instalarea Gitea in K8s, util pentru personalizarea modului in care Gitea este instalat prin Helm; folosit in special pentru a evita problemele generate de folosirea valkey-cluster sau de folosirea versiunii complexe de postgresql-ha (high availability); de asemenea, permite ca datele sa fie salvate persistent
