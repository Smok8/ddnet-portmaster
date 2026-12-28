# Parches de código — DDNet v1.4

Base: https://github.com/ddnet/ddnet
commit `a49e52d7b81fbeae3d518ac045e612378ed20856`.

Aplicar desde la raíz del repo:

```sh
git apply parche-ddnet-v1.4.patch
```

Verificado con `git apply --check --reverse` sobre el árbol que
compiló la v1.4. Incluye GLES H700, dieta de memoria, lista online
diferida, texturas grandes a la mitad, botones B/A y foco con
cruceta en menús.
