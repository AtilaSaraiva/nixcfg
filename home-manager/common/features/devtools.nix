{ pkgs, config, ... }:

{
  home.packages = with pkgs; [
    conda
    podman-compose
    texliveFull
    mani

    latexit
    multissh
    center
  ];

  home.file."${config.folders.projects}/mani.yaml".text = ''
    sync_remotes: false
    sync_gitignore: true

    projects:
      simg:
        path: julia/SeismicImagingTools.jl
        url: git@github.com:AtilaSaraiva/SeismicImagingTools.jl.git

        single_branch: false

        remotes:
          lab: git@gitlab.com:AtilaSaraiva/SeismicImagingTools.jl.git
          claude: clau:Files/SeismicImagingTools.jl
          claude1: clau:Files/simg1
          cos1: cos1:Files/projects/julia/SeismicImagingTools.jl
          cos: cos:projects/julia/SeismicImagingTools.jl
          jc: jc:Files/Codigos/projects/julia/SeismicImagingTools.jl
          betinha: betinha:Files/Codigos/projects/julia/SeismicImagingTools.jl
          tri: tri:/scratch/saraivaq/SeismicImagingTools.jl
          rorq: rorq:/scratch/saraivaq/SeismicImagingTools.jl
          fir: rorq:/scratch/saraivaq/SeismicImagingTools.jl
          saigml: saigml:projects/julia/SeismicImagingTools.jl

        desc: Seismic inversion framework
        tags: [ julia, seismic, annex ]

      thesis:
        path: myPhdThesis
        url: git@github.com:AtilaSaraiva/myPhdThesis.git
        tags: [ thesis ]

      french:
        path: learningFrench
        url: git@github.com:AtilaSaraiva/learningFrench.git
        remotes:
          claude: clau:Files/learningFrench
        tags: [ french language ]

      beamer:
        path: beamerTemplate
        url: git@github.com:AtilaSaraiva/beamerTemplate.git
        remotes: 
          claude: clau:Files/beamerTemplate
          hub: git@github.com:AtilaSaraiva/beamerTemplate.git

      seqcomp:
        path: julia/SequentialZfpCompression.jl
        url: git@github.com:AtilaSaraiva/SequentialZfpCompression.jl.git
        tags: [ julia, compression ]

      seismakie:
        path: julia/SeisMakie.jl
        url: git@github.com:AtilaSaraiva/SeisMakie.jl.git
        tags: [ julia, plotting ]

      seisprocessing:
        path: julia/SeisProcessing.jl
        url: git@github.com:AtilaSaraiva/SeisProcessing.jl.git
        tags: [ julia, seismic ]

      seismain:
        path: julia/SeisMain.jl
        url: git@github.com:AtilaSaraiva/SeisMain.jl.git
        tags: [ julia, seismic ]

      seisreconstruction:
        path: julia/SeisReconstruction.jl
        url: git@github.com:AtilaSaraiva/SeisReconstruction.jl.git
        tags: [ julia, seismic ]

    specs:
      custom:
        output: table
        parallel: true

    targets:
      all:
        all: true

    themes:
      custom:
        table:
          options:
            draw_border: true
            separate_columns: true
            separate_header: true
            separate_rows: true

    tasks:
      st:
        desc: show working tree status
        spec: custom
        target: all
        theme: custom
        cmd: git status -s

      last-commit-msg:
        desc: show last commit
        cmd: git log -1 --pretty=%B

      last-commit-date:
        desc: show last commit date
        cmd: |
          git log -1 --format="%cd (%cr)" -n 1 --date=format:"%d  %b %y" \
          | sed 's/ //'

      branch:
        desc: show current git branch
        cmd: git rev-parse --abbrev-ref HEAD

      overview:
        desc: show branch, local and remote diffs, last commit and date
        spec: custom
        target: all
        theme: custom
        commands:
          - task: branch
          - task: last-commit-msg
          - task: last-commit-date
  '';
}
