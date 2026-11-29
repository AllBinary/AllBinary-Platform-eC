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
// package org.allbinary.media.image.cache
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StdUtil"
import "HashMap"
import "StringMaker"
import "BufferedImageInfo"

public class BufferedImageInfoFactory : JObject
{
public:
   BufferedImageInfoFactory jinit_BufferedImageInfoFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

HashMap BufferedImageInfoFactory_hashMap;

void BufferedImageInfoFactory_jclinit()
{
   static bool jdone = false;
      StdUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = StdUtil_getInstance();
    
   BufferedImageInfoFactory_hashMap = jtemp1.createHashMap();
}

BufferedImageInfo BufferedImageInfoFactory_getInstance3(int width, int height, int type)
{
        StringMaker stringbuffer;
        JString key;
        BufferedImageInfo bufferedImageInfo;
        stringbuffer = (StringMaker { }).jinit_StringMaker_0();
        stringbuffer.appendint(width);
        stringbuffer.appendint(height);
        stringbuffer.appendint(type);
        key = stringbuffer.toString();
        bufferedImageInfo = ((BufferedImageInfo)((BufferedImageInfoFactory_jclinit(), BufferedImageInfoFactory_hashMap).get_(key)));
        if (bufferedImageInfo == null) {
            bufferedImageInfo = (BufferedImageInfo { }).jinit_BufferedImageInfo_3(width, height, type);
            (BufferedImageInfoFactory_jclinit(), BufferedImageInfoFactory_hashMap).put(key, bufferedImageInfo);
        }
        return bufferedImageInfo;
}


