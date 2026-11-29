// Generated Code Do Not Modify
// package org.allbinary.logic.visual.media
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "ImageIOUtil"
import "BufferedImage"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "HashMap"
import "AbFile"
import "ImageUtil"
import "RenderedImage"
import "CommonLabels"
import "StringMaker"
import "MediaData"
import "StdUtil"

//import com.sun.imageio.plugins.common.ImageUtil;
public class MediaUtil : JObject
{
public:
   LogUtil logUtil;

   void jfields_MediaUtil()
   {
    this.logUtil = LogUtil_getInstance();
   }
   MediaUtil jinit_MediaUtil_0()
   {
      jinit_JObject_0();
      jfields_MediaUtil();
      {
      }
      return this;
   }
   virtual void saveImageFile(AbFile originalImageFile, JString newImageFileName, JString category, MediaData mediaData, int newWidth, int newHeight)
   {
      LogConfigTypeFactory jtemp1;
      LogConfigTypeFactory jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
        BufferedImage bufferedImage;
        AbFile imageFile;
        ImageUtil imageUtil;
        BufferedImage newBufferedImage;
        bool isWritten;
        if (originalImageFile == null || !originalImageFile.isFile()) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Original Image File Does Not Exist.")));
        }
        bufferedImage = ImageIOUtil_read(originalImageFile);
        if (bufferedImage == null) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Unable to find ImageReader for this file.")));
        }
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            HashMap hashMap;
            hashMap = MediaUtil_getImageBufferPropertyHashMap(bufferedImage);
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Image Properties: ")), JR_ofString(hashMap.toString())), this, JR_lit("saveImageFile()"));
        }
        imageFile = AbFile_createAbFile(JR_concat(JR_ofString(category), JR_ofString(newImageFileName)));
        imageFile.createNewFile();
        imageUtil = ImageUtil_getInstance();
        newBufferedImage = imageUtil.createBufferedImageForSave(bufferedImage, newWidth, newHeight);
        isWritten = ImageIOUtil_write(((RenderedImage)(newBufferedImage)), mediaData.getName(), imageFile);
        if (!isWritten) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Unable to write.")));
        }
        jtemp2 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VIEW)) {
            CommonLabels commonLabels;
            StringMaker stringBuffer;
            commonLabels = CommonLabels_getInstance();
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Get Path: "));
            stringBuffer.append(originalImageFile.getPath());
            stringBuffer.append(JR_lit("\nNewImageFileName: "));
            stringBuffer.append(newImageFileName);
            stringBuffer.append(JR_lit("\nCategory: "));
            stringBuffer.append(category);
            stringBuffer.append(JR_lit("\nSave File Type: "));
            stringBuffer.append(mediaData.getName());
            jtemp3 = stringBuffer.append(JR_lit("\nNew"));
            jtemp3.append(commonLabels.WIDTH_LABEL);
            stringBuffer.appendint(newWidth);
            jtemp4 = stringBuffer.append(JR_lit("\nNew"));
            jtemp4.append(commonLabels.HEIGHT_LABEL);
            stringBuffer.appendint(newHeight);
            stringBuffer.append(JR_lit("\nFile Length: "));
            stringBuffer.appendlong(((int64) originalImageFile.length()));
            stringBuffer.append(JR_lit("\nNew File Length: "));
            stringBuffer.appendlong(((int64) imageFile.length()));
            this.logUtil.putF(stringBuffer.toString(), this, JR_lit("saveImageFile()"));
        }
   }
};

MediaUtil MediaUtil_instance;

void MediaUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MediaUtil_instance = (MediaUtil { }).jinit_MediaUtil_0();
}

MediaUtil MediaUtil_getInstance()
{
        return (MediaUtil_jclinit(), MediaUtil_instance);
}

HashMap MediaUtil_getImageBufferPropertyHashMap(BufferedImage bufferedImage)
{
      StdUtil jtemp5;
        HashMap hashMap;
        JString * propertyStringArray;
        jtemp5 = StdUtil_getInstance();
        hashMap = jtemp5.createHashMap();
        propertyStringArray = bufferedImage.getPropertyNames();
        if (propertyStringArray != null) {
            { int index; for (index = 0; index < JR_len(propertyStringArray); index++) {
                JObject propertyObject;
                propertyObject = bufferedImage.getProperty(propertyStringArray[index]);
                hashMap.put(propertyStringArray[index], propertyObject.toString());
            } }
        }
        return hashMap;
}


