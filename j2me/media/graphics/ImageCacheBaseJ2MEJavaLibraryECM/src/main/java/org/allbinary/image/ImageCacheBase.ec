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
// package org.allbinary.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "ImageFactory"
import "StdUtil"
import "ABHashtable"
import "BasicArrayList"
import "BasicArrayListD"
import "NullImage"
import "Image"
import "StringMaker"
import "InputStream"
import "CommonSeps"
import "CommonLabels"

public class ImageCacheBase : JObject
{
public:
   LogUtil logUtil;
   ImageFactory imageFactory;
   ABHashtable hashtable;
   int SIZE;
   int * widths;
   int * heights;
   BasicArrayList * listOfList;
   BasicArrayList * availableListOfList;
   int volume;
   int nextIndex;

   void jfields_ImageCacheBase()
   {
      StdUtil jtemp1;
    this.logUtil = LogUtil_getInstance();
    this.imageFactory = ImageFactory_getInstance();
    jtemp1 = StdUtil_getInstance();
    this.hashtable = jtemp1.createHashtable();
    this.SIZE = 128;
    this.widths = ((int *) JR_newArray(sizeof(int), this.SIZE));
    this.heights = ((int *) JR_newArray(sizeof(int), this.SIZE));
    this.listOfList = ((BasicArrayList *) JR_newArray(sizeof(BasicArrayList), this.SIZE));
    this.availableListOfList = ((BasicArrayList *) JR_newArray(sizeof(BasicArrayList), this.SIZE));
    this.volume = 0;
    this.nextIndex = 0;
   }
   ImageCacheBase jinit_ImageCacheBase_0()
   {
      jinit_JObject_0();
      jfields_ImageCacheBase();
      {
        { int index; for (index = JR_len(this.listOfList) - 1; index >= 0; index--) {
            this.listOfList[JR_index((void *)(this.listOfList), index)] = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        } }
        { int index; for (index = JR_len(this.availableListOfList) - 1; index >= 0; index--) {
            this.availableListOfList[JR_index((void *)(this.availableListOfList), index)] = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        } }
      }
      return this;
   }
   virtual Image getImage(JObject resourceId)
   {
        JObject imageCanBeNull;
        imageCanBeNull = this.hashtable.get_(resourceId);
        if (imageCanBeNull == null) {
            return (NullImage_jclinit(), NullImage_NULL_IMAGE);
        }
        return ((Image)(imageCanBeNull));
   }
   virtual void releaseAll()
   {
      BasicArrayList jtemp2;
      BasicArrayList jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
        { int index; for (index = JR_len(this.listOfList) - 1; index >= 0; index--) {
            jtemp2 = this.availableListOfList[JR_index((void *)(this.availableListOfList), index)];
            jtemp2.clear();
            jtemp3 = this.availableListOfList[JR_index((void *)(this.availableListOfList), index)];
            jtemp3.addAllList(this.listOfList[JR_index((void *)(this.listOfList), index)]);
        } }
        jtemp6 = (StringMaker { }).jinit_StringMaker_0();
        jtemp5 = jtemp6.append(JR_lit("ImageCache: "));
        jtemp4 = jtemp5.append(this.toString());
        this.logUtil.putF(jtemp4.toString(), this, JR_lit("releaseAll"));
   }
   virtual int getIndexWH(int width, int height)
   {
        int foundIndex;
        int size;
        foundIndex = -1;
        size = JR_len(this.widths);
        { int index; for (index = 0; index < size; index++) {
            if (this.widths[JR_index((void *)(this.widths), index)] == width && this.heights[JR_index((void *)(this.heights), index)] == height) {
                foundIndex = index;
                return foundIndex;
            }
        } }
        return foundIndex;
   }
   virtual Image getFromAvailable(int foundIndex, int width, int height)
   {
      BasicArrayList jtemp7;
        if (foundIndex != -1) {
            jtemp7 = this.availableListOfList[JR_index((void *)(this.availableListOfList), foundIndex)];
            if (jtemp7.size() > 0) {
                BasicArrayList list;
                list = this.availableListOfList[JR_index((void *)(this.availableListOfList), foundIndex)];
                return ((Image)(list.removeAt(list.size() - 1)));
            }
        }
        return (NullImage_jclinit(), NullImage_NULL_IMAGE);
   }
   virtual Image get_(JString caller, int width, int height)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual Image getWithKey(JObject key)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual Image createImage(JString caller, int width, int height)
   {
        return this.imageFactory.createImage(caller, width, height);
   }
   virtual Image createImageFromInputStream(JObject key, InputStream inputStream)
   {
        return this.imageFactory.createImageFromInputStream_2(key, inputStream);
   }
   virtual JString toString()
   {
      BasicArrayList jtemp8;
      BasicArrayList jtemp9;
      CommonSeps jtemp10;
      CommonLabels jtemp11;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        { int index; for (index = this.nextIndex - 1; index >= 0; index--) {
            int width;
            int height;
            int total;
            int totalAvailable;
            width = this.widths[JR_index((void *)(this.widths), index)];
            height = this.heights[JR_index((void *)(this.heights), index)];
            jtemp8 = this.listOfList[JR_index((void *)(this.listOfList), index)];
            total = jtemp8.size();
            jtemp9 = this.availableListOfList[JR_index((void *)(this.availableListOfList), index)];
            totalAvailable = jtemp9.size();
            stringBuffer.append(JR_lit(" w: "));
            stringBuffer.appendint(width);
            stringBuffer.append(JR_lit(" h: "));
            stringBuffer.appendint(height);
            jtemp10 = CommonSeps_getInstance();
            stringBuffer.append(jtemp10.SPACE);
            jtemp11 = CommonLabels_getInstance();
            stringBuffer.append(jtemp11.TOTAL_LABEL);
            stringBuffer.appendint(total);
            stringBuffer.append(JR_lit(" available: "));
            stringBuffer.appendint(totalAvailable);
        } }
        return stringBuffer.toString();
   }
   virtual ABHashtable getHashtableP()
   {
        return this.hashtable;
   }
   virtual void init(Image image)
   {
   }
   virtual void initProgress()
   {
   }
};


void ImageCacheBase_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


