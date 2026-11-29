/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.graphics
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class RendererStateFactory : JObject
{
public:
   bool loaded;
   bool surfaceChanged;

   void jfields_RendererStateFactory()
   {
    this.loaded = false;
    this.surfaceChanged = false;
   }

   RendererStateFactory jinit_RendererStateFactory_0()
   {
      jinit_JObject_0();
      jfields_RendererStateFactory();
      return this;
   }
   virtual void setLoaded(bool loaded)
   {
        this.loaded = loaded;
   }
   virtual bool isLoaded()
   {
        return this.loaded;
   }
   virtual void setSurfaceChanged(bool initialized)
   {
        this.surfaceChanged = initialized;
   }
   virtual bool isSurfaceChanged()
   {
        return this.surfaceChanged;
   }
};

RendererStateFactory RendererStateFactory_instance;

void RendererStateFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   RendererStateFactory_instance = (RendererStateFactory { }).jinit_RendererStateFactory_0();
}

RendererStateFactory RendererStateFactory_getInstance()
{
        return (RendererStateFactory_jclinit(), RendererStateFactory_instance);
}


