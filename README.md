Практическое задание с k8s

поднять все можно по команде
kubectl apply -f filename.yaml

чтобы проверить, что все работает, переходим в C:\Windows\System32\drivers\etc в hosts.txt и добавляем 127.0.0.1 hello-world.info

потом пишем minikube tunnel, что бы мы могли создать связь нашего пк и кластер Minikube, запущенный через Docker Driver.
переходим по http://hello-world.info и видим сообщение