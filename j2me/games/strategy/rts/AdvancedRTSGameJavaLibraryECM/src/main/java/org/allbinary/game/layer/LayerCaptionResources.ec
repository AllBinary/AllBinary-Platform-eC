/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class LayerCaptionResources : JObject
{
public:
   JString RESOURCE;

   void jfields_LayerCaptionResources()
   {
    this.RESOURCE = JR_lit("/unit_message_bubbled_box.png");
   }
   LayerCaptionResources jinit_LayerCaptionResources_0()
   {
      jinit_JObject_0();
      jfields_LayerCaptionResources();
      {
      }
      return this;
   }
};

LayerCaptionResources LayerCaptionResources_instance;

void LayerCaptionResources_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LayerCaptionResources_instance = (LayerCaptionResources { }).jinit_LayerCaptionResources_0();
}

LayerCaptionResources LayerCaptionResources_getInstance()
{
        return (LayerCaptionResources_jclinit(), LayerCaptionResources_instance);
}


