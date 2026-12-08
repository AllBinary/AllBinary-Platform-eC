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
// package views.admin.inventory
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "MediaUtil"
import "StoreFrontInterface"
import "ItemInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringValidationUtil"
import "FileUtil"
import "StringMaker"
import "URLGLOBALS"
import "AbFile"
import "AbPathData"
import "ByteArrayInputStream"
import "UploadMediaSingleton"
import "MediaData"
import "MediaTypeData"
import "CommonStrings"

public class InventoryUploadMediaUtil : JObject
{
public:
   LogUtil logUtil;
   MediaUtil mediaUtil;
   int LARGEWIDTH;
   int LARGEHEIGHT;
   int MEDIUMWIDTH;
   int MEDIUMHEIGHT;
   int SMALLWIDTH;
   int SMALLHEIGHT;
   JString SMALL;
   JString MEDIUM;
   JString LARGE;
   JObject storeFrontInterface;
   JObject itemInterface;

   void jfields_InventoryUploadMediaUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.mediaUtil = MediaUtil_getInstance();
    this.LARGEWIDTH = 1024;
    this.LARGEHEIGHT = 1024;
    this.MEDIUMWIDTH = 256;
    this.MEDIUMHEIGHT = 256;
    this.SMALLWIDTH = 128;
    this.SMALLHEIGHT = 128;
    this.SMALL = JR_lit("Small");
    this.MEDIUM = JR_lit("Medium");
    this.LARGE = JR_lit("Large");
   }
   InventoryUploadMediaUtil jinit_InventoryUploadMediaUtil_2(JObject storeFrontInterface, JObject itemInterface)
   {
      jinit_JObject_0();
      jfields_InventoryUploadMediaUtil();
      {
        this.storeFrontInterface = storeFrontInterface;
        this.itemInterface = itemInterface;
      }
      return this;
   }
   virtual JObject saveFiles(char * byteArray, JString fileName, MediaData mediaData)
   {
      LogConfigTypeFactory jtemp1;
      StringValidationUtil jtemp2;
      AbPathData jtemp3;
      LogConfigTypeFactory jtemp4;
      LogConfigTypeFactory jtemp5;
      MediaTypeData jtemp6;
      LogConfigTypeFactory jtemp7;
      LogConfigTypeFactory jtemp8;
      LogConfigTypeFactory jtemp9;
      LogConfigTypeFactory jtemp10;
      LogConfigTypeFactory jtemp11;
        FileUtil fileUtil;
        StringMaker stringBuffer;
        JString fullPath;
        AbFile imageDirectoryFile;
        AbFile originalImageFile;
        UploadMediaSingleton uploadMedia;
        bool isMediaSupported;
        MediaData defaultMediaData;
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.CATEGORY)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Start FileName: ")), JR_ofString(fileName)), this, JR_lit("saveFiles()"));
        }
        jtemp2 = StringValidationUtil_getInstance();
        if (jtemp2.isEmpty(fileName)) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Image File Name Was Null")));
        }
        fileUtil = FileUtil_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(URLGLOBALS_getWebappPath());
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(this.storeFrontInterface, "getCurrentHostNamePath"))(this.storeFrontInterface)));
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getCategory"))(this.itemInterface)));
        fullPath = stringBuffer.toString();
        imageDirectoryFile = AbFile_createAbFile(fullPath);
        if (!imageDirectoryFile.isDirectory()) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Unable to save file to non existant directory")));
        }
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append(fullPath);
        stringBuffer.append(fileName);
        jtemp3 = AbPathData_getInstance();
        stringBuffer.append(jtemp3.EXTENSION_SEP);
        stringBuffer.append(mediaData.getName());
        originalImageFile = AbFile_createAbFile(stringBuffer.toString());
        jtemp4 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.CATEGORY)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Saving Original Image: ")), JR_ofObject(originalImageFile)), this, JR_lit("saveFiles()"));
        }
        originalImageFile.createNewFile();
        fileUtil.write_2_InputStreamAbFile((ByteArrayInputStream { }).jinit_ByteArrayInputStream_1((void *)(byteArray)), originalImageFile);
        uploadMedia = UploadMediaSingleton_getInstance();
        isMediaSupported = uploadMedia.isWriterSupported(mediaData.getName()) || uploadMedia.isReaderSupported(mediaData.getName());
        jtemp5 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.CATEGORY)) {
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append(JR_lit("Is Image Type: "));
            stringBuffer.append(mediaData.getName());
            stringBuffer.append(JR_lit(" supported: "));
            stringBuffer.appendboolean(isMediaSupported);
            this.logUtil.putF(stringBuffer.toString(), this, JR_lit("saveFiles()"));
        }
        defaultMediaData = MediaData_getDefault();
        this.setFileNames(fileName);
        if (isMediaSupported) {
            bool isMediaResizable;
            jtemp6 = MediaTypeData_getInstance();
            isMediaResizable = uploadMedia.isWriterMedia(mediaData.getName(), jtemp6.RESIZABLE_MEDIA);
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.CATEGORY)) {
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append(JR_lit("Is "));
                stringBuffer.append(mediaData.toString());
                stringBuffer.append(JR_lit(" Image Resize Supported:"));
                stringBuffer.appendboolean(uploadMedia.isSupported(mediaData.getName()));
                stringBuffer.append(JR_lit(" WriterMedia: "));
                stringBuffer.appendboolean(isMediaResizable);
                this.logUtil.putF(stringBuffer.toString(), this, JR_lit("saveFiles()"));
            }
            if (isMediaResizable) {
                jtemp10 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.CATEGORY)) {
                    this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Saving Small Image: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSmallImage"))(this.itemInterface)))), this, JR_lit("saveFiles()"));
                }
                this.mediaUtil.saveImageFile(originalImageFile, ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSmallImage"))(this.itemInterface)), fullPath, mediaData, this.SMALLWIDTH, this.SMALLHEIGHT);
                this.mediaUtil.saveImageFile(originalImageFile, ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getMediumImage"))(this.itemInterface)), fullPath, mediaData, this.MEDIUMWIDTH, this.MEDIUMHEIGHT);
                this.mediaUtil.saveImageFile(originalImageFile, ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getLargeImage"))(this.itemInterface)), fullPath, mediaData, this.LARGEWIDTH, this.LARGEHEIGHT);
            } else {
                bool isConvertable;
                isConvertable = mediaData.isConvertableTo(defaultMediaData);
                jtemp8 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.CATEGORY)) {
                    stringBuffer.delete_(0, stringBuffer.length());
                    stringBuffer.append(JR_lit("Converting: "));
                    stringBuffer.append(defaultMediaData.getName());
                    stringBuffer.append(JR_lit(" into "));
                    stringBuffer.append(mediaData.getName());
                    stringBuffer.append(JR_lit(" if Convertable is it: "));
                    stringBuffer.appendboolean(isConvertable);
                    this.logUtil.putF(stringBuffer.toString(), this, JR_lit("saveFiles()"));
                }
                if (isConvertable) {
                    jtemp9 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.CATEGORY)) {
                        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Saving Small Image: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSmallImage"))(this.itemInterface)))), this, JR_lit("saveFiles()"));
                    }
                    this.mediaUtil.saveImageFile(originalImageFile, ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSmallImage"))(this.itemInterface)), fullPath, defaultMediaData, this.SMALLWIDTH, this.SMALLHEIGHT);
                    this.mediaUtil.saveImageFile(originalImageFile, ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getMediumImage"))(this.itemInterface)), fullPath, defaultMediaData, this.MEDIUMWIDTH, this.MEDIUMHEIGHT);
                    this.mediaUtil.saveImageFile(originalImageFile, ((JString)((void * (*)(void *))JR_method(this.itemInterface, "getLargeImage"))(this.itemInterface)), fullPath, defaultMediaData, this.LARGEWIDTH, this.LARGEHEIGHT);
                } else {
                    AbFile smallImageFile;
                    AbFile mediumImageFile;
                    AbFile largeImageFile;
                    smallImageFile = AbFile_createAbFile(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSmallImage"))(this.itemInterface)));
                    smallImageFile.createNewFile();
                    fileUtil.write_2_InputStreamAbFile((ByteArrayInputStream { }).jinit_ByteArrayInputStream_1((void *)(byteArray)), smallImageFile);
                    mediumImageFile = AbFile_createAbFile(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getMediumImage"))(this.itemInterface)));
                    smallImageFile.createNewFile();
                    fileUtil.write_2_InputStreamAbFile((ByteArrayInputStream { }).jinit_ByteArrayInputStream_1((void *)(byteArray)), mediumImageFile);
                    largeImageFile = AbFile_createAbFile(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getSmallImage"))(this.itemInterface)));
                    largeImageFile.createNewFile();
                    fileUtil.write_2_InputStreamAbFile((ByteArrayInputStream { }).jinit_ByteArrayInputStream_1((void *)(byteArray)), largeImageFile);
                }
            }
        }
        jtemp11 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.CATEGORY)) {
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.putF(commonStrings.END, this, JR_lit("saveFiles()"));
        }
        return this.itemInterface;
   }
   void setFileNames(JString fileName)
   {
      AbPathData jtemp12;
      MediaData jtemp13;
        StringMaker stringBuffer;
        JString END;
        JString newImageFileName;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(this.itemInterface, "getId"))(this.itemInterface)));
        jtemp12 = AbPathData_getInstance();
        stringBuffer.append(jtemp12.EXTENSION_SEP);
        jtemp13 = MediaData_getDefault();
        stringBuffer.append(jtemp13.getName());
        END = stringBuffer.toString();
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append(fileName);
        stringBuffer.append(this.SMALL);
        stringBuffer.append(END);
        newImageFileName = stringBuffer.toString();
        ((void (*)(void *, void *))JR_method(this.itemInterface, "setSmallImage"))(this.itemInterface, newImageFileName);
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append(fileName);
        stringBuffer.append(this.MEDIUM);
        stringBuffer.append(END);
        newImageFileName = stringBuffer.toString();
        ((void (*)(void *, void *))JR_method(this.itemInterface, "setMediumImage"))(this.itemInterface, newImageFileName);
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append(fileName);
        stringBuffer.append(this.LARGE);
        stringBuffer.append(END);
        newImageFileName = stringBuffer.toString();
        ((void (*)(void *, void *))JR_method(this.itemInterface, "setLargeImage"))(this.itemInterface, newImageFileName);
   }
};


void InventoryUploadMediaUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


