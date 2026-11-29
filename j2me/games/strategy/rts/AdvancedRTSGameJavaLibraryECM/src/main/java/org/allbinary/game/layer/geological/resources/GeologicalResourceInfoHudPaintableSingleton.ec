/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer.geological.resources
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GeologicalResourceInfoHudPaintable"

public class GeologicalResourceInfoHudPaintableSingleton : JObject
{
public:

   GeologicalResourceInfoHudPaintableSingleton jinit_GeologicalResourceInfoHudPaintableSingleton_0()
   {
      jinit_JObject_0();
      return this;
   }
};

GeologicalResourceInfoHudPaintable GeologicalResourceInfoHudPaintableSingleton_instance;

void GeologicalResourceInfoHudPaintableSingleton_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GeologicalResourceInfoHudPaintableSingleton_instance = (GeologicalResourceInfoHudPaintable { }).jinit_GeologicalResourceInfoHudPaintable_0();
}

GeologicalResourceInfoHudPaintable GeologicalResourceInfoHudPaintableSingleton_getInstance()
{
        return (GeologicalResourceInfoHudPaintableSingleton_jclinit(), GeologicalResourceInfoHudPaintableSingleton_instance);
}


