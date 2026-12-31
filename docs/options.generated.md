## chad\.browser\.bookmarks

Browser bookmarks\.



*Type:*
(list of ((bookmark submodule) or (directory submodule))) or (attribute set of ((bookmark submodule) or (directory submodule))) convertible to it



*Default:*

```nix
[ ]
```



*Example:*

```nix
[
  {
    bookmarks = [
      {
        keyword = "nixpkgs";
        name = "NixOS Search - Packages";
        tags = [
          "nix"
        ];
        url = "https://search.nixos.org/packages";
      }
    ];
    name = "Nix sites";
    toolbar = true;
  }
  {
    name = "Nix Chad";
    url = "https://github.com/mstream/nix-chad";
  }
]
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/browser\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/browser.nix)



## chad\.browser\.extraExtensions



Additional Firefox extensions to be installed for the user\.



*Type:*
function that evaluates to a(n) list of package



*Default:*

```nix
_: [ ]
```



*Example:*

```nix
exts: with exts; [ grammarly ];

```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/browser\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/browser.nix)



## chad\.diskSpaceWarning\.enable



Check free disk space every hour and show a notification when it is
running low\. Each kind of notification is shown at most once a day\.
Nothing is ever deleted\.



*Type:*
boolean



*Default:*

```nix
true
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/disk-space-warning\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/disk-space-warning.nix)



## chad\.diskSpaceWarning\.criticalBelowGB



Amount of free disk space, in gigabytes, below which a critical
notification is shown, even if a regular warning has been shown
recently\.



*Type:*
positive integer, meaning >0



*Default:*

```nix
20
```



*Example:*

```nix
10
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/disk-space-warning\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/disk-space-warning.nix)



## chad\.diskSpaceWarning\.warnBelowGB



Amount of free disk space, in gigabytes, below which a warning
notification is shown\.



*Type:*
positive integer, meaning >0



*Default:*

```nix
40
```



*Example:*

```nix
60
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/disk-space-warning\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/disk-space-warning.nix)



## chad\.docker\.cleanUp\.enable



Periodically remove unused Docker data from the default Colima
virtual machine and return the freed space to macOS\.
It deletes anonymous volumes and untagged images which are not
used by any container, and build cache which has not been used
for a week\.
Containers, tagged images and named volumes are preserved\.
Nothing happens when Colima is not running\.



*Type:*
boolean



*Default:*

```nix
true
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/docker\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/docker.nix)



## chad\.editor\.documentWidth



Ideal maximum document’s width measured in number of characters\.



*Type:*
signed integer



*Default:*

```nix
72
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.extremeMeasures



Make editor block repetitive actions that could be replaced
with more robust alternative\.



*Type:*
boolean



*Default:*

```nix
false
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.close\.suffixes\.currentBuffer



close the current buffer



*Type:*
string



*Default:*

```nix
"bc"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.comment\.suffixes\.addEndOfLine



add at the end of line



*Type:*
string



*Default:*

```nix
"lA"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.comment\.suffixes\.addLineAbove



add line above



*Type:*
string



*Default:*

```nix
"lO"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.comment\.suffixes\.addLineBelow



add line below



*Type:*
string



*Default:*

```nix
"lo"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.comment\.suffixes\.block



block operator-pending



*Type:*
string



*Default:*

```nix
"b"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.comment\.suffixes\.line



line operator-pending



*Type:*
string



*Default:*

```nix
"l"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.comment\.suffixes\.toggleBlock



toggle block



*Type:*
string



*Default:*

```nix
"tb"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.comment\.suffixes\.toggleLine



toggle line



*Type:*
string



*Default:*

```nix
"tl"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.debug\.suffixes\.toggleDiagnosticsWindow



toggle diagnostics window



*Type:*
string



*Default:*

```nix
"x"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.find\.suffixes\.codeDefinitions



code definitions



*Type:*
string



*Default:*

```nix
"cd"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.find\.suffixes\.codeImplementations



code implementations



*Type:*
string



*Default:*

```nix
"ci"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.find\.suffixes\.codeReferences



code references



*Type:*
string



*Default:*

```nix
"cr"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.find\.suffixes\.codeTypeDefinitions



code type definitions



*Type:*
string



*Default:*

```nix
"ct"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.find\.suffixes\.files



files



*Type:*
string



*Default:*

```nix
"f"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.find\.suffixes\.gitBranches



Git branches



*Type:*
string



*Default:*

```nix
"gb"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.find\.suffixes\.gitCommits



Git commits



*Type:*
string



*Default:*

```nix
"gc"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.find\.suffixes\.gitLocalChanges



Git local changes



*Type:*
string



*Default:*

```nix
"gl"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.find\.suffixes\.gitStash



Git stashed changes



*Type:*
string



*Default:*

```nix
"gs"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.find\.suffixes\.vimBuffers



Vim buffers



*Type:*
string



*Default:*

```nix
"vb"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.find\.suffixes\.vimCommands



Vim commands



*Type:*
string



*Default:*

```nix
"vc"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.find\.suffixes\.vimHelp



Vim help topics



*Type:*
string



*Default:*

```nix
"vh"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.find\.suffixes\.words



words across files



*Type:*
string



*Default:*

```nix
"w"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.goTo\.suffixes\.declaration



declaration



*Type:*
string



*Default:*

```nix
"D"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.goTo\.suffixes\.definition



definition



*Type:*
string



*Default:*

```nix
"d"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.goTo\.suffixes\.implementation



implementation



*Type:*
string



*Default:*

```nix
"i"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.goTo\.suffixes\.nextProblem



next problem



*Type:*
string



*Default:*

```nix
"]"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.goTo\.suffixes\.previousProblem



previous problem



*Type:*
string



*Default:*

```nix
"["
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.refactor\.suffixes\.action



action



*Type:*
string



*Default:*

```nix
"a"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.refactor\.suffixes\.format



format



*Type:*
string



*Default:*

```nix
"f"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.refactor\.suffixes\.name



name



*Type:*
string



*Default:*

```nix
"n"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.select\.suffixes\.decrement



decrement selection



*Type:*
string



*Default:*

```nix
"d"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.select\.suffixes\.increment



increment selection



*Type:*
string



*Default:*

```nix
"i"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.categorized\.select\.suffixes\.initialize



initialize selection



*Type:*
string



*Default:*

```nix
"s"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.uncategorized\.cancel



Cancel current selection or mode



*Type:*
string



*Default:*

```nix
"<ESC>"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.uncategorized\.confirm



Confirm current selection



*Type:*
string



*Default:*

```nix
"<CR>"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.uncategorized\.moveToBottomWindow



Move to window on the bottom



*Type:*
string



*Default:*

```nix
"<C-j>"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.uncategorized\.moveToLeftWindow



Move to window on the left



*Type:*
string



*Default:*

```nix
"<C-h>"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.uncategorized\.moveToRightWindow



Move to window on the right



*Type:*
string



*Default:*

```nix
"<C-l>"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.uncategorized\.moveToTopWindow



Move to window on the top



*Type:*
string



*Default:*

```nix
"<C-k>"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.uncategorized\.scrollDown



Scroll content down (half a page)



*Type:*
string



*Default:*

```nix
"<C-d>"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.uncategorized\.scrollDownFullPage



Scroll content down (full page)



*Type:*
string



*Default:*

```nix
"<C-f>"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.uncategorized\.scrollUp



Scroll content up (half a page)



*Type:*
string



*Default:*

```nix
"<C-u>"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.uncategorized\.scrollUpFullPage



Scroll content up (full page)



*Type:*
string



*Default:*

```nix
"<C-b>"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.uncategorized\.selectNext



Select next item on a list



*Type:*
string



*Default:*

```nix
"<C-n>"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.uncategorized\.selectPrevious



Select previous item on a list



*Type:*
string



*Default:*

```nix
"<C-p>"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.uncategorized\.showKeyMappings



Show key mappings



*Type:*
string



*Default:*

```nix
"\\"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.uncategorized\.showSymbolInfo



Show information about the symbol under the cursor



*Type:*
string



*Default:*

```nix
"K"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.uncategorized\.switchToNextTab



switch to next tab



*Type:*
string



*Default:*

```nix
"<TAB>"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.keyMappings\.uncategorized\.switchToPreviousTab



switch to previous tab



*Type:*
string



*Default:*

```nix
"<S-TAB>"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.lineNumbering



Absolute: line numbers counted from the beginning of the document
Relative: line numbers counted from the current cursor position



*Type:*
one of “absolute”, “relative”



*Default:*

```nix
"relative"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.editor\.tabWidth



Tabulation width measured in number of characters\.



*Type:*
signed integer



*Default:*

```nix
2
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/editor>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/editor)



## chad\.email\.enable



Install Thunderbird and configure email accounts in it\.



*Type:*
boolean



*Default:*

```nix
false
```



*Example:*

```nix
true
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/email\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/email.nix)



## chad\.email\.accounts



Email accounts to be used in Thunderbird\. Values are options of
email accounts described in the manual of Home Manager\. Exactly
one of the accounts has to be the primary one\.
Messages are signed by default when the default GPG key is set\.
The public key has to be imported in Thunderbird manually\.
Passwords are not managed\. Thunderbird asks for them\.



*Type:*
attribute set of attribute set of anything



*Default:*

```nix
{ }
```



*Example:*

```nix
{
  personal = {
    address = "bob@gmail.com";
    flavor = "gmail.com";
    primary = true;
    realName = "Bob";
  };
}
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/email\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/email.nix)



## chad\.extraFonts



Additional fonts to be installed, besides the one used by the
terminal\.



*Type:*
function that evaluates to a(n) list of package



*Default:*

```nix
_: [ ]
```



*Example:*

```nix
pkgs: [ pkgs.nerd-fonts.fira-code ];

```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad)



## chad\.extraPackages



Additional nixpkgs packages to be accessible for the user\.



*Type:*
function that evaluates to a(n) list of package



*Default:*

```nix
_: [ ]
```



*Example:*

```nix
pkgs: with pkgs; [ cowsay ];

```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad)



## chad\.fontSize



A desired font size in tools that have means to set it fixed\.



*Type:*
signed integer



*Default:*

```nix
12
```



*Example:*

```nix
16
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad)



## chad\.git\.alternativeGitIdentities



Alternative Git identities for selected repositories\.



*Type:*
list of (submodule)



*Default:*

```nix
[ ]
```



*Example:*

```nix
[
  {
    repositoryUrl = "git@github.com:somecompany/**";
    sshKeyPath = "~/.ssh/work_id_rsa";
    userEmail = "me@somecompany.com";
  }
]
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/git\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/git.nix)



## chad\.git\.alternativeGitIdentities\.\*\.repositoryUrl



Git repository URL\.



*Type:*
string

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/git\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/git.nix)



## chad\.git\.alternativeGitIdentities\.\*\.sshKeyPath



Path to a SSH private key\.



*Type:*
string

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/git\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/git.nix)



## chad\.git\.alternativeGitIdentities\.\*\.userEmail



Key\.



*Type:*
string

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/git\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/git.nix)



## chad\.git\.extraSettings



Additional Git settings\.



*Type:*
attribute set of attribute set of anything



*Default:*

```nix
{ }
```



*Example:*

```nix
{
  pull = {
    rebase = true;
  };
}
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/git\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/git.nix)



## chad\.git\.repositorySettings



Git settings for selected repositories\. They take precedence over
the ones used everywhere, but not over the ones set inside of a
repository\. The ones selected by a directory have a lower
precedence than the ones selected by a URL, including alternative
Git identities\.



*Type:*
list of (submodule)



*Default:*

```nix
[ ]
```



*Example:*

```nix
[
  {
    repositoryUrls = [
      "git@github.com:somecompany/**"
      "https://github.com/somecompany/**"
    ];
    settings = {
      commit = {
        gpgSign = true;
      };
    };
  }
]
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/git\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/git.nix)



## chad\.git\.repositorySettings\.\*\.directories



Directories with Git repositories, including the ones which do not
have any remotes\. Paths are relative to the home directory of the
user\.



*Type:*
list of string



*Default:*

```nix
[ ]
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/git\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/git.nix)



## chad\.git\.repositorySettings\.\*\.repositoryUrls



Patterns of Git repository URLs\. It is enough for one of them to
match any of the remotes\. They are case sensitive\.



*Type:*
list of string



*Default:*

```nix
[ ]
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/git\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/git.nix)



## chad\.git\.repositorySettings\.\*\.settings



Git settings of the matching repositories\.



*Type:*
attribute set of attribute set of anything



*Default:*

```nix
{ }
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/git\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/git.nix)



## chad\.github\.aliases



Aliases of GitHub CLI commands\. Attribute names are used as
subcommands of gh\. Values are commands without the leading “gh”,
or shell expressions when they start with “!”\.
They are also available in directories where the GH_CONFIG_DIR
variable is set with the terminal\.directoryVariables option, as
long as it points to a directory inside of the home directory\.



*Type:*
attribute set of string



*Default:*

```nix
{ }
```



*Example:*

```nix
{
  my-issues = "issue list --assignee @me";
  web = "!gh repo view --web \"$@\"";
}
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/github\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/github.nix)



## chad\.gpg\.defaultKey



A fingerprint of a key to be used for GPG signing by default\.
This is expected to be different for individuals\.
The key is not part of this repository and has to be provided
manually\. GPG is not configured when it is not set\.



*Type:*
null or string



*Default:*

```nix
null
```



*Example:*

```nix
"0123456789ABCDEF0123456789ABCDEF01234567"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/gpg\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/gpg.nix)



## chad\.gpg\.publicKey



A file with your own public key\. It is imported to the keyring
and trusted ultimately, so do not use it for keys of other
people\. The file is copied to the Nix store, which everybody can
read, so it must not contain any secret keys\. Used only when the
default key is set\.



*Type:*
null or absolute path



*Default:*

```nix
null
```



*Example:*

```nix
./public-key.asc
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/gpg\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/gpg.nix)



## chad\.gpg\.sshKeygrips



Keygrips of keys which the GPG agent offers for SSH
authentication\. A keygrip is not the same as a fingerprint\. It
is printed by “gpg --list-secret-keys --with-keygrip”\. Keys
stored on smart cards do not have to be listed\. Used only when
the default key is set\.



*Type:*
list of string matching the pattern \[0-9A-Fa-f]{40}



*Default:*

```nix
[ ]
```



*Example:*

```nix
[
  "BE318F09150F6CB0724FFEC0319EE1D7FC029354"
]
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/gpg\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/gpg.nix)



## chad\.initialSetup



Should be enabled when the switch is run for the first time



*Type:*
boolean



*Default:*

```nix
false
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad)



## chad\.keyboard\.disableKeyRepeat



Holding keys does not make characters being typed repeatedly\.



*Type:*
boolean



*Default:*

```nix
true
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/keyboard\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/keyboard.nix)



## chad\.keyboard\.remapCapsLock



Treat Caps Lock key as Escape key\.



*Type:*
boolean



*Default:*

```nix
true
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/keyboard\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/keyboard.nix)



## chad\.keyboard\.remapLeftArrow



Treat Left Arrow key as Right Control key\.



*Type:*
boolean



*Default:*

```nix
false
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/keyboard\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/keyboard.nix)



## chad\.keyboard\.shortcuts



A set of macOS desktop-level shortcuts\.



*Type:*
attribute set of (submodule) *(read only)*



*Default:*

```nix
{
  screenshot = {
    modifierKeys = [
      "command"
      "shift"
    ];
    otherKey = "S";
  };
}
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/keyboard\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/keyboard.nix)



## chad\.keyboard\.shortcuts\.\<name>\.modifierKeys



A list of modifier keys\.



*Type:*
list of (one of “command”, “control”, “option”, “shift”) *(read only)*



*Default:*

```nix
[ ]
```



*Example:*

```nix
[
  "command"
  "shift"
]
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/keyboard\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/keyboard.nix)



## chad\.keyboard\.shortcuts\.\<name>\.otherKey



A non-modifier key\.



*Type:*
one of “0”, “1”, “2”, “3”, “4”, “5”, “6”, “7”, “8”, “9”, “A”, “B”, “C”, “D”, “E”, “F”, “G”, “H”, “I”, “J”, “K”, “L”, “M”, “N”, “O”, “P”, “Q”, “R”, “S”, “T”, “U”, “V”, “W”, “X”, “Y”, “Z” *(read only)*



*Example:*

```nix
"S"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/keyboard\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/keyboard.nix)



## chad\.manageWindows\.enable



Keep windows occupy maximum available share of space on desktop\.
Uses own emulation of multiple desktops/spaces\.



*Type:*
boolean



*Default:*

```nix
false
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/manage-windows\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/manage-windows.nix)



## chad\.manageWindows\.exclusions



List of windows which should be floating instead of being
managed automatically\.
Application names and window titles can be figured out using
this command:

```shell
  aerospace list-windows --all
```



*Type:*
list of (submodule)



*Default:*

```nix
[ ]
```



*Example:*

```nix
[
  {
    app = "^Discord$";
    title = ".*Dialog$";
  }
]
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/manage-windows\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/manage-windows.nix)



## chad\.manageWindows\.exclusions\.\*\.app



Regex for application name\.



*Type:*
string



*Example:*

```nix
"^Discord$"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/manage-windows\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/manage-windows.nix)



## chad\.manageWindows\.exclusions\.\*\.title



Regex for window title\.



*Type:*
string



*Default:*

```nix
".*"
```



*Example:*

```nix
".*Dialog$"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/manage-windows\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/manage-windows.nix)



## chad\.mouse\.naturalScrollDirection



Should content scroll opposite to the swipe/roll direction\.



*Type:*
boolean



*Default:*

```nix
true
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/mouse\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/mouse.nix)



## chad\.software\.openSourceOnly



Restricts software to Open Source only\.



*Type:*
boolean



*Default:*

```nix
true
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/software\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/software.nix)



## chad\.ssh\.hosts



SSH client configuration of hosts\. Attribute names are host
patterns and values are options described in the manual of
ssh_config\.
Private keys are not managed and have to be provided manually\.



*Type:*
attribute set of attribute set of anything



*Default:*

```nix
{ }
```



*Example:*

```nix
{
  "*.example.com" = {
    IdentityFile = "~/.ssh/work_id_rsa";
    User = "bob";
  };
}
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/ssh\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/ssh.nix)



## chad\.terminal\.abbreviations\.enable



Enables expandable command abbreviations\.



*Type:*
boolean



*Default:*

```nix
true
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/terminal>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/terminal)



## chad\.terminal\.abbreviations\.extraAbbreviations



An attribute set that maps aliases (the top level attribute names
in this option) to abbreviations\. Abbreviations are expanded with
the longer phrase after they are entered\.
The “%” character marks a place for the cursor\.
When only Open Source software is allowed, plain aliases are used
instead\. The placeholder is skipped if it is the last word, and
abbreviations which have it anywhere else are not available\.



*Type:*
attribute set of string



*Default:*

```nix
{ }
```



*Example:*

```nix
{
  gco = "git checkout";
  l = "less";
}
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/terminal>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/terminal)



## chad\.terminal\.bashInitExtra



Additional initialization for interactive Bash sessions\.



*Type:*
strings concatenated with “\\n”



*Default:*

```nix
""
```



*Example:*

```nix
''
  export VAR1=val1
  export VAR2=val2
''
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/terminal>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/terminal)



## chad\.terminal\.directoryVariables



Environment variables which are set only inside of the given
directories, including all the directories below\. Paths are
relative to the home directory of the user\.
They are set with direnv, before the \.envrc file of a project, so
it can override them\.



*Type:*
attribute set of attribute set of string



*Default:*

```nix
{ }
```



*Example:*

```nix
{
  "Development/projects/work" = {
    DOCKER_DEFAULT_PLATFORM = "linux/amd64";
  };
}
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/terminal>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/terminal)



## chad\.terminal\.keyBindings



Additional key bindings for terminal emulator\.



*Type:*
list of (submodule)



*Default:*

```nix
[ ]
```



*Example:*

```nix
[
  {
    chars = "\\u000c";
    key = "K";
    mods = "Control";
  }
]
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/terminal>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/terminal)



## chad\.terminal\.keyBindings\.\*\.chars



Substitution\.



*Type:*
string

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/terminal>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/terminal)



## chad\.terminal\.keyBindings\.\*\.key



Key\.



*Type:*
string

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/terminal>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/terminal)



## chad\.terminal\.keyBindings\.\*\.mods



Modifier key(s)\.



*Type:*
string

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/terminal>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/terminal)



## chad\.terminal\.warnAboutShadowedBinaries



Programs provided by Nix take precedence over the ones installed
in other ways, for example with Homebrew\. When enabled, a new
shell session lists the programs which are ignored because of
that, but only if the list has changed since the last time\.
The list can be displayed at any time with the
“shadowed-binaries” command\.



*Type:*
boolean



*Default:*

```nix
true
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/terminal>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/terminal)



## chad\.terminal\.zshInitExtra

Additional initialization for ZSH sessions\.



*Type:*
strings concatenated with “\\n”



*Default:*

```nix
""
```



*Example:*

```nix
''
  export VAR1=val1  
  export VAR2=val2
''
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/terminal>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/terminal)



## chad\.user\.email



User’s e-mail address\.



*Type:*
string



*Example:*

```nix
"bob@example.com"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/user\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/user.nix)



## chad\.user\.homeDirectories



A list of directories to be created in the home
directory of the user\.
It is up to the user to provide the contents of these
directories\.



*Type:*
list of string



*Default:*

```nix
[ ]
```



*Example:*

```nix
[
  "Development/exercises"
  "Development/presentations"
  "Development/projects"
]
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/user\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/user.nix)



## chad\.user\.name



User’s name\.



*Type:*
string



*Example:*

```nix
"bob"
```

*Declared by:*
 - [\<nix-chad/modules/darwin/chad/user\.nix>](https://github.com/mstream/nix-chad/blob/main/modules/darwin/chad/user.nix)


