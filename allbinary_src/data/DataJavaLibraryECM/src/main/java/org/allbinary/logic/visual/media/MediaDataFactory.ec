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
import "MediaData"

public class MediaDataFactory : JObject
{
public:
   MediaData AVI;
   MediaData BMP;
   MediaData CEL;
   MediaData FITS;
   MediaData FLI;
   MediaData GBR;
   MediaData GIF;
   MediaData GIH;
   MediaData JPG;
   MediaData PIX;
   MediaData PNG;
   MediaData PNM;
   MediaData PSD;
   MediaData PSP;
   MediaData PS;
   MediaData SGI;
   MediaData SWF;
   MediaData TGA;
   MediaData TIFF;
   MediaData WMF;

   void jfields_MediaDataFactory()
   {
    this.AVI = (MediaData { }).jinit_MediaData_1(JR_lit("avi"));
    this.BMP = (MediaData { }).jinit_MediaData_1(JR_lit("bmp"));
    this.CEL = (MediaData { }).jinit_MediaData_1(JR_lit("cel"));
    this.FITS = (MediaData { }).jinit_MediaData_1(JR_lit("fits"));
    this.FLI = (MediaData { }).jinit_MediaData_1(JR_lit("fli"));
    this.GBR = (MediaData { }).jinit_MediaData_1(JR_lit("gbr"));
    this.GIF = (MediaData { }).jinit_MediaData_1(JR_lit("gif"));
    this.GIH = (MediaData { }).jinit_MediaData_1(JR_lit("gih"));
    this.JPG = (MediaData { }).jinit_MediaData_1(JR_lit("jpg"));
    this.PIX = (MediaData { }).jinit_MediaData_1(JR_lit("pix"));
    this.PNG = (MediaData { }).jinit_MediaData_1(JR_lit("png"));
    this.PNM = (MediaData { }).jinit_MediaData_1(JR_lit("pnm"));
    this.PSD = (MediaData { }).jinit_MediaData_1(JR_lit("psd"));
    this.PSP = (MediaData { }).jinit_MediaData_1(JR_lit("psp"));
    this.PS = (MediaData { }).jinit_MediaData_1(JR_lit("ps"));
    this.SGI = (MediaData { }).jinit_MediaData_1(JR_lit("SGI"));
    this.SWF = (MediaData { }).jinit_MediaData_1(JR_lit("swf"));
    this.TGA = (MediaData { }).jinit_MediaData_1(JR_lit("tga"));
    this.TIFF = (MediaData { }).jinit_MediaData_1(JR_lit("tiff"));
    this.WMF = (MediaData { }).jinit_MediaData_1(JR_lit("wmf"));
   }

   MediaDataFactory jinit_MediaDataFactory_0()
   {
      jinit_JObject_0();
      jfields_MediaDataFactory();
      return this;
   }
};

MediaDataFactory MediaDataFactory_instance;

void MediaDataFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MediaDataFactory_instance = (MediaDataFactory { }).jinit_MediaDataFactory_0();
}

MediaDataFactory MediaDataFactory_getInstance()
{
        return (MediaDataFactory_jclinit(), MediaDataFactory_instance);
}


