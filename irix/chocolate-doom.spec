product chocolate_doom
    id "Chocolate Doom"
    image sw
        id "Software Renderer"
        version 303
        subsys base default
            id "Base Software"
            replaces chocolate_doom.sw.base 0 1000000000
            exp chocolate_doom.sw.base
        endsubsys
    endimage
    image data
        id "Data Files"
        version 303
        subsys base default
            id "Base Data"
            replaces chocolate_doom.data.base 0 1000000000
            exp chocolate_doom.data.base
        endsubsys
    endimage
endproduct