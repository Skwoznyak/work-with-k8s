Создал секрет

kiril@DESKTOP-RT653FJ MINGW64 ~
$ kubectl create secret generic second-excersice \
> --from-literal=username=skwoznyak \
> --from-literal=password=<DOCKER_password>\
> -n homework2
secret/second-excersice created

создал namespace
$ kubectl create namespace homework2
namespace/homework2 created

посмотрел общую информацию и проверил что я в нужном неймспейсе
kiril@DESKTOP-RT653FJ MINGW64 ~
$ kubectl config view --minify
apiVersion: v1
clusters:
- cluster:
    certificate-authority: C:\Users\kiril\.minikube\ca.crt
    extensions:
    - extension:
        last-update: Thu, 16 Jul 2026 15:46:32 MSK
        provider: minikube.sigs.k8s.io
        version: v1.38.1
      name: cluster_info
    server: https://127.0.0.1:63798
  name: minikube
contexts:
- context:
    cluster: minikube
    extensions:
    - extension:
        last-update: Thu, 16 Jul 2026 15:46:32 MSK
        provider: minikube.sigs.k8s.io
        version: v1.38.1
      name: context_info
    namespace: default
    user: minikube
  name: minikube
current-context: minikube
kind: Config
users:
- name: minikube
  user:
    client-certificate: C:\Users\kiril\.minikube\profiles\minikube\client.crt
    client-key: C:\Users\kiril\.minikube\profiles\minikube\client.key

сменить namespace
$ kubectl config set-context --current --namespace=homework2
Context "minikube" modified.

удобная проверка неймспейса
kiril@DESKTOP-RT653FJ MINGW64 ~
$ kubectl config view --minify | grep namespace
    namespace: homework2

проверка наличия sectrets в namespace
kiril@DESKTOP-RT653FJ MINGW64 ~
$ kubectl get secrets -n homework2
NAME               TYPE     DATA   AGE
second-excersice   Opaque   2      29s

создал деплоймент и положил его в файл, флаг --dry-run=client говорит о том что бы не пушить этот деплоймент в кубер, а только создать, для редактирования
kiril@DESKTOP-RT653FJ MINGW64 /c/courses/kuberCourses/kuberCourseYaml2
$ kubectl create deployment my-app --image=gcr.io/skwoznyak/second-exercise --replicas=3 --dry-run=client -o yaml > deployment.yaml

создать сервис к уже имеющему деплойменту
kiril@DESKTOP-RT653FJ MINGW64 /c/courses/kuberCourses/kuberCourseYaml2
$ kubectl expose deployment my-app --type=NodePort --port=8080 --target-port=8080 -n homework2
service/my-app exposed

создать ingress
kiril@DESKTOP-RT653FJ MINGW64 /c/courses/kuberCourses/kuberCourseYaml2
$ kubectl create ingress my-app-ingress --class=nginx --rule="my-app.local/*=my-app:8080"
ingress.networking.k8s.io/my-app-ingress created

cоздать тонель
minikube-tunnel

в папке etc/hosts.txt написать 127.0.0.1 my-app.local -> перейти на http://my-app.local/ -> увидеть результат того, что все развернуто и работает