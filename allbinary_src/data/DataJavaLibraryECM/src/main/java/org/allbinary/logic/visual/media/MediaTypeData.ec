/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.logic.visual.media
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class MediaTypeData : JObject
{
public:
   JString RESIZABLE_MEDIA;
   JString NOT_RESIZABLE_MEDIA;

   void jfields_MediaTypeData()
   {
    this.RESIZABLE_MEDIA = JR_lit("RESIZABLE_MEDIA");
    this.NOT_RESIZABLE_MEDIA = JR_lit("NOT_RESIZABLE_MEDIA");
   }
   MediaTypeData jinit_MediaTypeData_0()
   {
      jinit_JObject_0();
      jfields_MediaTypeData();
      {
      }
      return this;
   }
};

MediaTypeData MediaTypeData_instance;

void MediaTypeData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MediaTypeData_instance = (MediaTypeData { }).jinit_MediaTypeData_0();
}

MediaTypeData MediaTypeData_getInstance()
{
        return (MediaTypeData_jclinit(), MediaTypeData_instance);
}


