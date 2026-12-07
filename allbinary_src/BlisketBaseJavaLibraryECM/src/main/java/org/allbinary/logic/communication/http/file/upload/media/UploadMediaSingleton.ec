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
// package org.allbinary.logic.communication.http.file.upload.media
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "HashMap"
import "StdUtil"
import "MediaData"
import "Set"
import "MediaIOUtil"
import "MediaTypeData"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"

public class UploadMediaSingleton : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   HashMap readerFileTypesHashMap;
   HashMap writerFileTypesHashMap;

   void jfields_UploadMediaSingleton()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   UploadMediaSingleton jinit_UploadMediaSingleton_0()
   {
      StdUtil jtemp1;
      StdUtil jtemp2;
      MediaTypeData jtemp3;
      LogConfigTypeFactory jtemp4;
      jinit_JObject_0();
      jfields_UploadMediaSingleton();
      {
        HashMap hashMap;
        JObject set_;
        JObject * mediaDataNameArray;
        int size;
        MediaIOUtil mediaIOUtil;
        JString RESIZABLE_MEDIA;
        JString * readerFileTypes;
        JString * writerFileTypes;
        jtemp1 = StdUtil_getInstance();
        this.readerFileTypesHashMap = jtemp1.createHashMap();
        jtemp2 = StdUtil_getInstance();
        this.writerFileTypesHashMap = jtemp2.createHashMap();
        hashMap = MediaData_toHashMap();
        set_ = hashMap.keySet();
        mediaDataNameArray = ((JObject *)((void * (*)(void *))JR_method(set_, "toArray"))(set_));
        size = JR_len(mediaDataNameArray);
        { int index; for (index = 0; index < size; index++) {
            JString mediaDataName;
            MediaData mediaData;
            mediaDataName = ((JString)(mediaDataNameArray[index]));
            mediaData = ((MediaData)(hashMap.get_(mediaDataName)));
            this.readerFileTypesHashMap.put(mediaData.getName(), mediaData.getType());
        } }
        mediaIOUtil = MediaIOUtil_getInstance();
        jtemp3 = MediaTypeData_getInstance();
        RESIZABLE_MEDIA = jtemp3.RESIZABLE_MEDIA;
        readerFileTypes = mediaIOUtil.getReaderFormatNames();
        { int index; for (index = 0; index < JR_len(readerFileTypes); index++) {
            this.readerFileTypesHashMap.put(readerFileTypes[index], RESIZABLE_MEDIA);
        } }
        writerFileTypes = mediaIOUtil.getWriterFormatNames();
        { int index; for (index = 0; index < JR_len(writerFileTypes); index++) {
            this.writerFileTypesHashMap.put(writerFileTypes[index], RESIZABLE_MEDIA);
        } }
        jtemp4 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.HTTPREQUEST)) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Supported Media Readers: "));
            stringBuffer.append(this.readerFileTypesHashMap.toString());
            stringBuffer.append(JR_lit(" Writers: "));
            stringBuffer.append(this.writerFileTypesHashMap.toString());
            this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.CONSTRUCTOR);
        }
      }
      return this;
   }
   virtual bool isReaderSupported(JString mediaFileType)
   {
        return this.readerFileTypesHashMap.containsKey(mediaFileType);
   }
   virtual bool isWriterSupported(JString mediaFileType)
   {
        return this.readerFileTypesHashMap.containsKey(mediaFileType);
   }
   virtual bool isSupported(JString mediaFileType)
   {
        return this.isReaderSupported(mediaFileType) && this.isWriterSupported(mediaFileType);
   }
   virtual bool isMedia_2(JString mediaFileType, JString aMediaType)
   {
        return this.isReaderMedia(mediaFileType, aMediaType) && this.isWriterMedia(mediaFileType, aMediaType);
   }
   virtual bool isReaderMedia(JString mediaFileType, JString aMediaType)
   {
        return this.isMedia_3(mediaFileType, aMediaType, this.readerFileTypesHashMap);
   }
   virtual bool isWriterMedia(JString mediaFileType, JString aMediaType)
   {
        return this.isMedia_3(mediaFileType, aMediaType, this.writerFileTypesHashMap);
   }
   bool isMedia_3(JString mediaFileType, JString aMediaType, HashMap hashMap)
   {
        if (hashMap.containsKey(mediaFileType)) {
            JString mediaType;
            mediaType = ((JString)(hashMap.get_(mediaFileType)));
            if (mediaType.compareTo(aMediaType) == 0) {
                return true;
            } else {
                return false;
            }
        } else {
            return false;
        }
   }
};

UploadMediaSingleton UploadMediaSingleton_uploadMedia = null;

void UploadMediaSingleton_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

// synchronized
UploadMediaSingleton UploadMediaSingleton_getInstance()
{
        if (UploadMediaSingleton_uploadMedia == null) {
            UploadMediaSingleton_uploadMedia = (UploadMediaSingleton { }).jinit_UploadMediaSingleton_0();
        }
        return UploadMediaSingleton_uploadMedia;
}


