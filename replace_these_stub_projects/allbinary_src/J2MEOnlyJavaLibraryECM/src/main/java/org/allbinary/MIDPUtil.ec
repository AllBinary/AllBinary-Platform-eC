/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2026 AllBinary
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
// package org.allbinary
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Image"
import "InputStream"
import "IOException"
import "Manager"
import "Player"
import "MediaException"
import "Form"
import "LcduiItem"

//like microemu-playn, so the languages without overloading can be generated. J2ME uses the MIDP overloads.
public class MIDPUtil : JObject
{
public:

   MIDPUtil jinit_MIDPUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual Image createImageWH(int width, int height)
   {
        return Image_createImageWH_2_intint(width, height);
   }
   virtual Image createImageFromByteArray(char * imageData, int imageOffset, int imageLength)
   {
        return Image_createImageFromByteArray_3_byteAintint((void *)(imageData), imageOffset, imageLength);
   }
   virtual Image createImageFromInputStream(InputStream inputStream)
   {
        return Image_createImageFromInputStream_1_InputStream(inputStream);
   }
   virtual JObject createPlayerFromInputStream(InputStream inputStream, JString type)
   {
        return Manager_createPlayerFromInputStream_2_InputStreamString(inputStream, type);
   }
   virtual int appendItem(Form form, LcduiItem item)
   {
        return form.appendItem_1_LcduiItem(item);
   }
};

MIDPUtil MIDPUtil_instance;

void MIDPUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MIDPUtil_instance = (MIDPUtil { }).jinit_MIDPUtil_0();
}

MIDPUtil MIDPUtil_getInstance()
{
        return (MIDPUtil_jclinit(), MIDPUtil_instance);
}


