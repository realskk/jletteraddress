jletteraddress.cls
==================

日本のはがきの宛名面のための，LaTeXのドキュメントクラスです．

## 同姓の連名

人数に応じた連名の配置や郵便番号の位置合わせについては、[DokuWiki「年賀状」](https://www.sakaki.works/doku/doku.php?id=%E5%B9%B4%E8%B3%80%E7%8A%B6) をご覧ください。

この fork では `\addfamilyaddress{姓}{{名}{敬称},{名}{敬称}}{郵便番号}{住所１}{住所２}` で１〜５名を縦書きにできます。
右から順に１人ずつ指定します。姓は右端だけに印字し、最長の名に合わせて敬称の開始位置を揃えます。
１文字の名は中央に置きます。長い姓や敬称は印刷前に PDF を確認してください。

```tex
\addfamilyaddress{山田}{{太郎}{様},{花子}{様},{一之介}{くん},{葵}{ちゃん}}
  {0000000}{見本県見本町二丁目}{}
```

[１〜５名の見本](family.pdf) は次のコマンドで生成できます。

```sh
platex family.tex
dvipdfmx -f ptex-haranoaji.map family.dvi
```

従来の５引数の `\addaddress` に加え、第２引数の後に連名とその敬称を加えた７引数形式も使えます。
差出人の２列目は `\sendernameb` で指定できます。
異体字命令等で PDF のしおりが作れない場合は `\documentclass[nobookmarks]{jletteraddress}` を指定してください。

LaTeXを使用して，日本のはがきの宛名面を作成することができます．
dvipdfmxを使っているなら，宛名はPDFのしおりに一覧表示することができます．

![BDF bookmark](pdfbookmark.png)


Usage
-----

まず，ドキュメントクラスを，TeXドキュメントの先頭に記述します．

``` tex
\documentclass[]{jletteraddress}
```

次に，差出人の名前，郵便番号，住所を，プリアンブルに記述します．

``` tex
\sendername{送り主 太郎}                   % Sender's name
\senderaddressa{東京都千代田区1-2-3}       % Sender's address 1
\senderaddressb{送り主マンション 九九九}   % Sender's address 2
\senderpostcode{9999999}                   % Sender's postcode
```

これで．ドキュメントに受取人の情報を追加することができます．
受取人を追加するには，`\addaddress`マクロを使用して，送り主の名前，郵便番号，そ
して住所を，`\begin{document}`と`\end{document}`の間に指定します．

``` tex
\begin{document}
  \addaddress
      {名前}
      {敬称}
      {郵便番号}
      {住所1}
      {住所2}
\end{document}
```

使用例は，example.texを参照してください．


Licence
-------

MIT
