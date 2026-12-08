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
// package org.allbinary.media.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "ImageUtil"
import "BufferedImage"
import "Point"
import "CommonLabels"
import "Graphics2D"

public class ImagesRatioUtil : JObject
{
public:
   LogUtil logUtil;
   ImageUtil imageUtil;

   void jfields_ImagesRatioUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.imageUtil = ImageUtil_getInstance();
   }
   ImagesRatioUtil jinit_ImagesRatioUtil_0()
   {
      jinit_JObject_0();
      jfields_ImagesRatioUtil();
      {
      }
      return this;
   }
   virtual bool isEqual(BufferedImage * bufferedImageArray, int totalImages)
   {
      BufferedImage jtemp1;
      BufferedImage jtemp2;
      BufferedImage jtemp3;
      BufferedImage jtemp4;
        int end;
        double ratio;
        end = totalImages;
        if (JR_len(bufferedImageArray) < totalImages) {
            end = JR_len(bufferedImageArray);
        }
        jtemp1 = bufferedImageArray[0];
        jtemp2 = bufferedImageArray[0];
        ratio = (((double) jtemp1.getWidth()) / ((double) jtemp2.getHeight()));
        { int index; for (index = 1; index < end; index++) {
            jtemp3 = bufferedImageArray[index];
            jtemp4 = bufferedImageArray[index];
            if (ratio != (((double) jtemp3.getWidth()) / ((double) jtemp4.getHeight()))) {
                return false;
            }
        } }
        return true;
   }
   virtual double getAverage(BufferedImage * bufferedImageArray, int totalImages)
   {
      BufferedImage jtemp5;
      BufferedImage jtemp6;
        double ratio;
        int end;
        ratio = 0.0;
        end = totalImages;
        if (JR_len(bufferedImageArray) < totalImages) {
            end = JR_len(bufferedImageArray);
        }
        { int index; for (index = 0; index < end; index++) {
            jtemp5 = bufferedImageArray[index];
            jtemp6 = bufferedImageArray[index];
            ratio += (((double) jtemp5.getWidth()) / ((double) jtemp6.getHeight()));
        } }
        return (ratio / ((double) end));
   }
   virtual BufferedImage fudge_2(BufferedImage bufferedImage, double ratio)
   {
        double imageRatio;
        Point point;
        int newHeight;
        int newWidth;
        CommonLabels commonLabels;
        BufferedImage newBufferedImage;
        Graphics2D g;
        imageRatio = (((double) bufferedImage.getWidth()) / ((double) bufferedImage.getHeight()));
        point = (Point { }).jinit_Point_0();
        newHeight = bufferedImage.getHeight();
        newWidth = bufferedImage.getWidth();
        if (ratio > imageRatio) {
            newWidth = ((int) (((double) bufferedImage.getHeight()) * ratio));
            point.x = (newWidth - bufferedImage.getWidth()) / 2;
        } else {
            newHeight = ((int) (((double) bufferedImage.getWidth()) / ratio));
            point.y = (newHeight - bufferedImage.getHeight()) / 2;
        }
        commonLabels = CommonLabels_getInstance();
        this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(commonLabels.WIDTH_LABEL), JR_ofInt(bufferedImage.getWidth()))), JR_ofString(JR_lit(" newWidth: ")))), JR_ofInt(newWidth))), JR_ofString(commonLabels.HEIGHT_LABEL))), JR_ofInt(bufferedImage.getHeight()))), JR_ofString(JR_lit(" newHeight: ")))), JR_ofInt(newHeight))), JR_ofString(JR_lit(" needed ratio: ")))), JR_ofDouble((((double) newWidth) / ((double) newHeight)))), this, JR_lit("fudge"));
        newBufferedImage = this.imageUtil.create(newWidth, newHeight);
        g = newBufferedImage.createGraphics();
        if (point.x > 0) {
            BufferedImage firstColumnBufferedImage;
            BufferedImage lastColumnBufferedImage;
            firstColumnBufferedImage = bufferedImage.getSubimage(0, 0, 1, bufferedImage.getHeight());
            lastColumnBufferedImage = bufferedImage.getSubimage(bufferedImage.getWidth() - 1, 0, 1, bufferedImage.getHeight());
            this.logUtil.putF(JR_lit("Draw some columns to fill in gap"), this, JR_lit("fudge"));
            { int index; for (index = 0; index < point.x; index++) {
                g.drawImage(firstColumnBufferedImage, index, 0, null);
                g.drawImage(lastColumnBufferedImage, newWidth - index, 0, null);
            } }
        }
        if (point.y > 0) {
            BufferedImage firstRowBufferedImage;
            BufferedImage lastRowBufferedImage;
            firstRowBufferedImage = bufferedImage.getSubimage(0, 0, bufferedImage.getWidth(), 1);
            lastRowBufferedImage = bufferedImage.getSubimage(0, bufferedImage.getHeight() - 1, bufferedImage.getWidth(), 1);
            this.logUtil.putF(JR_lit("Draw some rows to fill in gap"), this, JR_lit("fudge"));
            { int index; for (index = 0; index < point.y; index++) {
                g.drawImage(firstRowBufferedImage, 0, index, null);
                g.drawImage(lastRowBufferedImage, 0, newHeight - index, null);
            } }
        }
        g.drawImage(bufferedImage, point.x, point.y, bufferedImage.getWidth(), bufferedImage.getHeight(), null);
        return newBufferedImage;
   }
   virtual BufferedImage * fudge_3(BufferedImage * bufferedImageArray, int totalImages, double ratio)
   {
        int end;
        BufferedImage * fudgedBufferedImageArray;
        end = totalImages;
        if (JR_len(bufferedImageArray) < totalImages) {
            end = JR_len(bufferedImageArray);
        }
        fudgedBufferedImageArray = ((BufferedImage *) JR_newArray(sizeof(BufferedImage), end));
        { int index; for (index = 0; index < end; index++) {
            fudgedBufferedImageArray[index] = this.fudge_2(bufferedImageArray[index], ratio);
        } }
        return fudgedBufferedImageArray;
   }
};

ImagesRatioUtil ImagesRatioUtil_instance;

void ImagesRatioUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImagesRatioUtil_instance = (ImagesRatioUtil { }).jinit_ImagesRatioUtil_0();
}

ImagesRatioUtil ImagesRatioUtil_getInstance()
{
        return (ImagesRatioUtil_jclinit(), ImagesRatioUtil_instance);
}


