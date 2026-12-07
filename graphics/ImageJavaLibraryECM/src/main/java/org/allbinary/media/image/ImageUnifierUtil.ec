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
import "GraphicsEnvironment"
import "GraphicsDevice"
import "GraphicsConfiguration"
import "BufferedImage"
import "CommonLabels"
import "Graphics2D"
import "ImageUnifierProperties"

public class ImageUnifierUtil : JObject
{
public:
   LogUtil logUtil;
   ImageUtil imageUtil;

   void jfields_ImageUnifierUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.imageUtil = ImageUtil_getInstance();
   }
   ImageUnifierUtil jinit_ImageUnifierUtil_0()
   {
      jinit_JObject_0();
      jfields_ImageUnifierUtil();
      {
      }
      return this;
   }
   virtual GraphicsConfiguration getDefaultConfiguration()
   {
        GraphicsEnvironment ge;
        GraphicsDevice gd;
        ge = GraphicsEnvironment_getLocalGraphicsEnvironment();
        gd = ge.getDefaultScreenDevice();
        return gd.getDefaultConfiguration();
   }
   virtual BufferedImage getImage(BufferedImage * bufferedImageArray, ImageUnifierProperties imageUnifierProperties)
   {
      Integer jtemp1;
      ImageUnifierCell jtemp2;
      int jtemp3;
      Integer jtemp4;
      ImageUnifierCell jtemp5;
      Integer jtemp6;
      ImageUnifierCell jtemp7;
      Integer jtemp8;
      ImageUnifierCell jtemp9;
      Integer jtemp10;
        BufferedImage newBufferedImage;
        CommonLabels commonLabels;
        Graphics2D g;
        int columnIndex;
        int rowIndex;
        newBufferedImage = this.imageUtil.create(imageUnifierProperties.getWidth(), imageUnifierProperties.getHeight());
        commonLabels = CommonLabels_getInstance();
        this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Setting Image - ")), JR_ofString(commonLabels.WIDTH_LABEL))), JR_ofObject(newBufferedImage.getWidth()))), JR_ofString(commonLabels.HEIGHT_LABEL))), JR_ofObject(newBufferedImage.getHeight())), this, JR_lit("getImage"));
        g = newBufferedImage.createGraphics();
        columnIndex = 0;
        rowIndex = 0;
        { int index; for (index = 0; index < JR_len(bufferedImageArray); index++) {
            int x;
            int y;
            int totalColumnsMinusOne;
            jtemp2 = imageUnifierProperties.getImageUnifierCell();
            jtemp1 = jtemp2.getWidth();
            jtemp3 = columnIndex; columnIndex++;
            x = jtemp1.intValue() * jtemp3;
            jtemp5 = imageUnifierProperties.getImageUnifierCell();
            jtemp4 = jtemp5.getHeight();
            y = jtemp4.intValue() * rowIndex;
            this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Adding Image: ")), JR_ofInt(index))), JR_ofString(JR_lit(" x: ")))), JR_ofInt(x))), JR_ofString(JR_lit(" y: ")))), JR_ofInt(y)), this, JR_lit("getImage"));
            jtemp7 = imageUnifierProperties.getImageUnifierCell();
            jtemp9 = imageUnifierProperties.getImageUnifierCell();
            jtemp6 = jtemp7.getWidth();
            jtemp8 = jtemp9.getHeight();
            g.drawImage(bufferedImageArray[index], x, y, jtemp6.intValue(), jtemp8.intValue(), null);
            jtemp10 = imageUnifierProperties.getColumns();
            totalColumnsMinusOne = (jtemp10.intValue() - 1);
            if (columnIndex > totalColumnsMinusOne) {
                rowIndex++;
                columnIndex = 0;
            }
        } }
        g.dispose();
        return newBufferedImage;
   }
};

ImageUnifierUtil ImageUnifierUtil_instance;

void ImageUnifierUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImageUnifierUtil_instance = (ImageUnifierUtil { }).jinit_ImageUnifierUtil_0();
}

ImageUnifierUtil ImageUnifierUtil_getInstance()
{
        return (ImageUnifierUtil_jclinit(), ImageUnifierUtil_instance);
}


