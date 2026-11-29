// Generated Code Do Not Modify
// package org.allbinary.logic.visual.media
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ImageIO"

public class MediaIOUtil : JObject
{
public:

   MediaIOUtil jinit_MediaIOUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual JString * getReaderFormatNames()
   {
        return ImageIO_getReaderFormatNames();
   }
   virtual JString * getWriterFormatNames()
   {
        return ImageIO_getWriterFormatNames();
   }
};

MediaIOUtil MediaIOUtil_instance;

void MediaIOUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MediaIOUtil_instance = (MediaIOUtil { }).jinit_MediaIOUtil_0();
}

MediaIOUtil MediaIOUtil_getInstance()
{
        return (MediaIOUtil_jclinit(), MediaIOUtil_instance);
}


