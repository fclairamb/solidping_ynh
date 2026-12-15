### Données

La base SQLite, les fichiers envoyés et `config.env` sont dans `__DATA_DIR__`. Ils sont inclus dans les sauvegardes YunoHost.

### Configuration

Les réglages sont des variables d'environnement (voir la [référence de configuration](https://solidping.io/docs/configuration)). Ajoutez-les à `__DATA_DIR__/config.env`, une ligne `SP_NOM=valeur` chacune, puis redémarrez le service :

```bash
sudo systemctl restart __APP__
```

Les variables posées par le paquet (adresse d'écoute, URL publique, emplacement de la base) sont dans l'unité systemd et sont réécrites à chaque mise à jour ; `config.env` est conservé.

### Premier mot de passe

`config.env` contient le premier mot de passe administrateur choisi à l'installation. Il n'est lu que tant que ce mot de passe n'a pas été changé. Si vous l'avez perdu avant la première connexion, modifiez `SP_ADMIN_PASSWORD` dans ce fichier et redémarrez le service.

### Vérifications ICMP

Le service a la capacité `CAP_NET_RAW` : les vérifications ping et traceroute fonctionnent sans autre réglage.

### Vérifications navigateur

Les vérifications qui pilotent un vrai navigateur ont besoin d'un Chrome joignable en CDP (`SP_CHECKERS_BROWSER_CDP_URL`). Le paquet n'en installe pas.
