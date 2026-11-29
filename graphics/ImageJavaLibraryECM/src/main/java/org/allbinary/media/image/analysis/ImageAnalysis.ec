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
                keyInteger = Integer_valueOf_1(bufferedImage.getRGB(indexX, indexY));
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
        
        totalPixels = imageAnalysisResults.getImageColorRangeResults().getTotalPixelsChecked();
        
        colorAverage = imageAnalysisResults.getImageColorResults().getColorAverage();
        colorAverage.setAvgRed(((float) redTotal) / ((float) totalPixels));
        colorAverage.setAvgGreen(((float) greenTotal) / ((float) totalPixels));
        colorAverage.setAvgBlue(((float) blueTotal) / ((float) totalPixels));
        return imageAnalysisResults;
}

void ImageAnalysis_processColorRangeResults(ImageAnalysisResults imageAnalysisResults, JObject colorRangeInterface, Color color)
{
        if (((bool (*)(void *, void *))JR_method(colorRangeInterface, "isInRange"))(colorRangeInterface, color)) {
            
            imageAnalysisResults.getImageColorRangeResults().addMatchingPixelsChecked();
        } else {
        }
        
        imageAnalysisResults.getImageColorRangeResults().addTotalPixelsChecked();
}

void ImageAnalysis_processImageColorResults(ImageColorResults imageColorResults, JObject colorRangeInterface, Color color)
{
        
        if (color.getRed() < imageColorResults.getColorRange().getMinRed()) {
            
            imageColorResults.getColorRange().setMinRed(color.getRed());
        }
        
        if (color.getGreen() < imageColorResults.getColorRange().getMinGreen()) {
            
            imageColorResults.getColorRange().setMinGreen(color.getGreen());
        }
        
        if (color.getBlue() < imageColorResults.getColorRange().getMinBlue()) {
            
            imageColorResults.getColorRange().setMinBlue(color.getBlue());
        }
        
        if (color.getRed() > imageColorResults.getColorRange().getMaxRed()) {
            
            imageColorResults.getColorRange().setMaxRed(color.getRed());
        }
        
        if (color.getGreen() > imageColorResults.getColorRange().getMaxGreen()) {
            
            imageColorResults.getColorRange().setMaxGreen(color.getGreen());
        }
        
        if (color.getBlue() > imageColorResults.getColorRange().getMaxBlue()) {
            
            imageColorResults.getColorRange().setMaxBlue(color.getBlue());
        }
}


