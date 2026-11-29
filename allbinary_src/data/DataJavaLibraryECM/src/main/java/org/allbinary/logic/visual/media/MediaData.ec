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
import "StdUtil"
import "HashMap"
import "MediaTypeData"
import "MediaDataFactory"

public class MediaData : JObject
{
public:
   JString name;
   JString type;
   JString extension;
   MediaData jinit_MediaData_1(JString a_Name)
   {
      MediaTypeData jtemp2;
      jinit_JObject_0();
      {
        this.name = a_Name;
        this.extension = JR_concat(JR_ofString(JR_lit(".")), JR_ofString(this.name));
        jtemp2 = MediaTypeData_getInstance();
        this.type = jtemp2.NOT_RESIZABLE_MEDIA;
        (MediaData_jclinit(), MediaData_hashMap).put(a_Name, this);
      }
      return this;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual JString getType()
   {
        return this.type;
   }
   virtual JString getExtension()
   {
        return this.extension;
   }
   virtual bool isConvertableTo(MediaData mediaData)
   {
      MediaDataFactory jtemp3;
      MediaDataFactory jtemp4;
        jtemp3 = MediaDataFactory_getInstance();
        jtemp4 = MediaDataFactory_getInstance();
        if (this == jtemp3.GIF && mediaData == jtemp4.JPG) {
            return true;
        }
        return false;
   }
   virtual JString toString()
   {
        return this.getName();
   }
};

HashMap MediaData_hashMap;

void MediaData_jclinit()
{
   static bool jdone = false;
      StdUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = StdUtil_getInstance();
    
   MediaData_hashMap = jtemp1.createHashMap();
}

MediaData MediaData_get_(JString a_Name)
{
        MediaData mediaData;
        mediaData = ((MediaData)((MediaData_jclinit(), MediaData_hashMap).get_(a_Name)));
        if (mediaData != null) {
            return mediaData;
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Such MediaData")));
        }
}

MediaData MediaData_getDefault()
{
      MediaDataFactory jtemp5;
        jtemp5 = MediaDataFactory_getInstance();
        return jtemp5.JPG;
}

HashMap MediaData_toHashMap()
{
        return (MediaData_jclinit(), MediaData_hashMap);
}


