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
// package org.allbinary.media.image.analysis
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "CommonLabels"
import "ImageAnalysisResults"
import "BufferedImage"
import "ColorRangeInterface"
import "ColorCacheFactory"
import "ColorCacheable"
import "Color"
import "ColorAverage"
import "ImageColorResults"

public class ImageAnalysis : JObject
{
public:
   LogUtil logUtil;

   void jfields_ImageAnalysis()
   {
    this.logUtil = LogUtil_getInstance();
   }
   ImageAnalysis jinit_ImageAnalysis_0()
   {
      jinit_JObject_0();
      jfields_ImageAnalysis();
      {
      }
      return this;
   }
   virtual ImageAnalysisResults * process_2_BufferedImageAColorRangeInterface(BufferedImage * bufferedImageArray, JObject colorRangeInterface)
   {
      CommonLabels jtemp1;
        CommonStrings commonStrings;
        ImageAnalysisResults * imageAnalysisResultsArray;
        commonStrings = CommonStrings_getInstance();
        jtemp1 = CommonLabels_getInstance();
        this.logUtil.putF(JR_concat(JR_ofString(jtemp1.START), JR_ofString(((JString)((void * (*)(void *))JR_method(colorRangeInterface, "toString"))(colorRangeInterface)))), this, commonStrings.PROCESS);
        imageAnalysisResultsArray = ((ImageAnalysisResults *) JR_newArray(sizeof(ImageAnalysisResults), JR_len(bufferedImageArray)));
        { int index; for (index = 0; index < JR_len(bufferedImageArray); index++) {
            imageAnalysisResultsArray[index] = ImageAnalysis_process_2_BufferedImageAColorRangeInterface(bufferedImageArray[index], colorRangeInterface);
        } }
        return imageAnalysisResultsArray;
   }
};

ImageAnalysis ImageAnalysis_instance;

void ImageAnalysis_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImageAnalysis_instance = (ImageAnalysis { }).jinit_ImageAnalysis_0();
}

ImageAnalysis ImageAnalysis_getInstance()
{
        return (ImageAnalysis_jclinit(), ImageAnalysis_instance);
}

ImageAnalysisResults ImageAnalysis_process_2_BufferedImageColorRangeInterface(BufferedImage bufferedImage, JObject colorRangeInterface)
{
      JObject jtemp2;
      ImageColorRangeResults jtemp3;
      ImageColorResults jtemp4;
        ImageAnalysisResults imageAnalysisResults;
        int64 redTotal;
        int64 greenTotal;
        int64 blueTotal;
        int64 totalPixels;
        ColorAverage colorAverage;
        imageAnalysisResults = (ImageAnalysisResults { }).jinit_ImageAnalysisResults_0();
        redTotal = 0LL;
        greenTotal = 0LL;
        blueTotal = 0LL;
        { int indexY; for (indexY = 0; indexY < bufferedImage.getHeight(); indexY++) {
            { int indexX; for (indexX = 0; indexX < bufferedImage.getWidth(); indexX++) {
                Integer keyInteger;
                ColorCacheable colorCacheable;
                Color color;
                keyInteger = Integer_valueOf(bufferedImage.getRGB(indexX, indexY));
                jtemp2 = ColorCacheFactory_getInstance();
                colorCacheable = ((ColorCacheable)(((JObject)((void * (*)(void *, void *))JR_method(jtemp2, "get_"))(jtemp2, keyInteger))));
                color = colorCacheable.getColor();
                ImageAnalysis_processColorRangeResults(imageAnalysisResults, colorRangeInterface, color);
                ImageAnalysis_processImageColorResults(imageAnalysisResults.getImageColorResults(), colorRangeInterface, color);
                redTotal += ((int64) color.getRed());
                greenTotal += ((int64) color.getGreen());
                blueTotal += ((int64) color.getBlue());
            } }
        } }
        jtemp3 = imageAnalysisResults.getImageColorRangeResults();
        totalPixels = jtemp3.getTotalPixelsChecked();
        jtemp4 = imageAnalysisResults.getImageColorResults();
        colorAverage = jtemp4.getColorAverage();
        colorAverage.setAvgRed(((float) redTotal) / ((float) totalPixels));
        colorAverage.setAvgGreen(((float) greenTotal) / ((float) totalPixels));
        colorAverage.setAvgBlue(((float) blueTotal) / ((float) totalPixels));
        return imageAnalysisResults;
}

void ImageAnalysis_processColorRangeResults(ImageAnalysisResults imageAnalysisResults, JObject colorRangeInterface, Color color)
{
      ImageColorRangeResults jtemp5;
      ImageColorRangeResults jtemp6;
        if (((bool (*)(void *, void *))JR_method(colorRangeInterface, "isInRange"))(colorRangeInterface, color)) {
            jtemp5 = imageAnalysisResults.getImageColorRangeResults();
            jtemp5.addMatchingPixelsChecked();
        } else {
        }
        jtemp6 = imageAnalysisResults.getImageColorRangeResults();
        jtemp6.addTotalPixelsChecked();
}

void ImageAnalysis_processImageColorResults(ImageColorResults imageColorResults, JObject colorRangeInterface, Color color)
{
      ColorRange jtemp7;
      ColorRange jtemp8;
      ColorRange jtemp9;
      ColorRange jtemp10;
      ColorRange jtemp11;
      ColorRange jtemp12;
      ColorRange jtemp13;
      ColorRange jtemp14;
      ColorRange jtemp15;
      ColorRange jtemp16;
      ColorRange jtemp17;
      ColorRange jtemp18;
        jtemp7 = imageColorResults.getColorRange();
        if (color.getRed() < jtemp7.getMinRed()) {
            jtemp8 = imageColorResults.getColorRange();
            jtemp8.setMinRed(color.getRed());
        }
        jtemp9 = imageColorResults.getColorRange();
        if (color.getGreen() < jtemp9.getMinGreen()) {
            jtemp10 = imageColorResults.getColorRange();
            jtemp10.setMinGreen(color.getGreen());
        }
        jtemp11 = imageColorResults.getColorRange();
        if (color.getBlue() < jtemp11.getMinBlue()) {
            jtemp12 = imageColorResults.getColorRange();
            jtemp12.setMinBlue(color.getBlue());
        }
        jtemp13 = imageColorResults.getColorRange();
        if (color.getRed() > jtemp13.getMaxRed()) {
            jtemp14 = imageColorResults.getColorRange();
            jtemp14.setMaxRed(color.getRed());
        }
        jtemp15 = imageColorResults.getColorRange();
        if (color.getGreen() > jtemp15.getMaxGreen()) {
            jtemp16 = imageColorResults.getColorRange();
            jtemp16.setMaxGreen(color.getGreen());
        }
        jtemp17 = imageColorResults.getColorRange();
        if (color.getBlue() > jtemp17.getMaxBlue()) {
            jtemp18 = imageColorResults.getColorRange();
            jtemp18.setMaxBlue(color.getBlue());
        }
}


