/*
 * 
 * To change this license header, choose License Headers in Project Properties. 
 * To change this template file, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
// package org.allbinary.media.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "PNGImageWriter"
import "AbFileOutputStream"
import "StreamUtil"
import "AbFile"
import "BufferedImage"
import "File"
import "ImageWriter"
import "ImageOutputStream"
import "IOException"
import "ImageIO"
import "Iterator"
import "ImageWriteParam"
import "IIOImage"

public class ImagePersistanceUtil : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;

   void jfields_ImagePersistanceUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }

   ImagePersistanceUtil jinit_ImagePersistanceUtil_0()
   {
      jinit_JObject_0();
      jfields_ImagePersistanceUtil();
      return this;
   }
   virtual void saveWithBatik(AbFile file, BufferedImage bufferedImage)
   {
      StreamUtil jtemp1;
        PNGImageWriter batikPNGImageWriter;
        AbFileOutputStream fileOutputStream;
        batikPNGImageWriter = (PNGImageWriter { }).jinit_PNGImageWriter_0();
        fileOutputStream = AbFileOutputStream_createFromAbFile(file);
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            batikPNGImageWriter.writeImage(bufferedImage, fileOutputStream);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            jrethrow1 = jcaught1;
            }
            fileOutputStream.flush();
            jtemp1 = StreamUtil_getInstance();
            jtemp1.close(fileOutputStream);
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Wrote Image: ")), JR_ofString(file.getAbsolutePath())), this, this.commonStrings.SAVE);
   }
   virtual void saveWithImageIO_2_StringBufferedImage(JString filePath, BufferedImage bufferedImage)
   {
        this.saveWithImageIO_2_FileBufferedImage((File { }).jinit_File_1(filePath), bufferedImage);
   }
   virtual void saveWithImageIO_2_FileBufferedImage(File file, BufferedImage bufferedImage)
   {
        ImageWriter writer;
        ImageOutputStream ios;
        writer = null;
        ios = null;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JObject iter;
            ImageWriteParam iwp;
            iter = ImageIO_getImageWritersByFormatName(JR_lit("jpeg"));
            if (!((bool (*)(void *))JR_method(iter, "hasNext"))(iter)) {
                this.logUtil.putF(JR_lit("Unable to save image to jpeg file type."), this, this.commonStrings.SAVE);
                JR_pop(&jtry2); return;
            }
            writer = ((ImageWriter)(((JObject)((void * (*)(void *))JR_method(iter, "next"))(iter))));
            ios = ImageIO_createImageOutputStream(file);
            writer.setOutput(ios);
            iwp = writer.getDefaultWriteParam();
            iwp.setCompressionMode(ImageWriteParam_MODE_EXPLICIT);
            iwp.setCompressionQuality(0.95f);
            writer.write(null, (IIOImage { }).jinit_IIOImage_3(bufferedImage, null, null), iwp);
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Wrote Image: ")), JR_ofString(file.getAbsolutePath())), this, this.commonStrings.SAVE);
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.SAVE, e);
            }
            else jrethrow2 = jcaught2;
            }
            {
                JR_Frame jtry3;
                Throwable jrethrow3 = null;
                JR_push(&jtry3);
                if (setjmp(jtry3.buf) == 0) {
                if (ios != null) {
                    ios.flush();
                    {
                        JR_Frame jtry4;
                        Throwable jrethrow4 = null;
                        JR_push(&jtry4);
                        if (setjmp(jtry4.buf) == 0) {
                        if (ios != null) {
                            this.logUtil.putF(ios.toString(), ios, this.commonStrings.CLOSE);
                            ios.close();
                        }
                        JR_pop(&jtry4);
                        } else {
                        Throwable jcaught4 = jtry4.exception;
                        if (JR_isA(jcaught4, class(Exception))) {
                        Exception e = (Exception)jcaught4;
                        this.logUtil.put(this.commonStrings.EXCEPTION, ios, this.commonStrings.CLOSE, e);
                        }
                        else jrethrow4 = jcaught4;
                        }
                        if (jrethrow4 != null) JR_throw(jrethrow4);
                    }
                }
                if (writer != null) {
                    writer.dispose();
                }
                JR_pop(&jtry3);
                } else {
                Throwable jcaught3 = jtry3.exception;
                if (JR_isA(jcaught3, class(IOException))) {
                IOException e2 = (IOException)jcaught3;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.SAVE, e2);
                }
                else jrethrow3 = jcaught3;
                }
                if (jrethrow3 != null) JR_throw(jrethrow3);
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};

ImagePersistanceUtil ImagePersistanceUtil_instance;

void ImagePersistanceUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImagePersistanceUtil_instance = (ImagePersistanceUtil { }).jinit_ImagePersistanceUtil_0();
}

ImagePersistanceUtil ImagePersistanceUtil_getInstance()
{
        return (ImagePersistanceUtil_jclinit(), ImagePersistanceUtil_instance);
}


