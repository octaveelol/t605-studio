# Studio T605

 
[Installation sur les autres distributions Linux (en anglais)](INSTALL.md)
Application graphique en anglais et en français pour configurer les six boutons de la tablette SZ PENG YI T605 et les deux boutons du stylet sous Linux. Elle utilise Python, Tk et le service D-Bus d’Input Remapper 2.x.

## Installation

Téléchargez le paquet depuis les [versions publiées](https://github.com/octaveelol/t605-studio/releases), puis lancez depuis le dossier de téléchargement :

```sh
sudo apt install ./t605-studio_1.3.1_all.deb
```

Branchez la T605 et ouvrez **Studio T605** depuis le menu des applications. Choisissez une action ou saisissez un raccourci comme `Control_L + s`, puis cliquez sur **Appliquer à la tablette**. Le profil créé s’appelle **Studio T605**. La case de chargement automatique permet de le réactiver à la prochaine connexion.

## Compilation du paquet

Depuis la racine du dépôt, sur un système équipé de dpkg-deb :

```sh
make deb
```

Le paquet est créé dans `dist/`. Pour lancer directement les sources avec les dépendances installées, exécutez `./usr/bin/t605-studio`.

## Compatibilité

Le lancement de l’interface a été vérifié sur Ubuntu avec KDE et une T605 USB. Les touches d’entrée correspondent aux boutons observés sur cette tablette. Le paquet nécessite Python 3, Tk, gdbus et Input Remapper 2.x avec son service système. Les autres modèles, distributions et dispositions de clavier peuvent nécessiter des adaptations.

## Licence

Le code de Studio T605 est distribué sous [licence MIT](LICENSE). Input Remapper est une dépendance externe.
