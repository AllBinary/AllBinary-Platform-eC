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
import "Graphics2D"
import "AffineTransform"
import "AffineTransformOp"

public class MirrorImageUtil : JObject
{
public:
   LogUtil logUtil;
   ImageUtil imageUtil;

   void jfields_MirrorImageUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.imageUtil = ImageUtil_getInstance();
   }
   MirrorImageUtil jinit_MirrorImageUtil_0()
   {
      jinit_JObject_0();
      jfields_MirrorImageUtil();
      {
      }
      return this;
   }
   virtual BufferedImage getImage(BufferedImage bufferedImage, bool verticle, bool horizontal)
   {
        BufferedImage newBufferedImage;
        Graphics2D g;
        this.logUtil.putF(JR_lit("Starting"), this, JR_lit("getImage"));
        newBufferedImage = this.imageUtil.create(bufferedImage.getWidth(null), bufferedImage.getHeight(null));
        g = newBufferedImage.createGraphics();
        if (verticle) {
            AffineTransform tx;
            AffineTransformOp op;
            tx = AffineTransform_getScaleInstance(1, -1);
            tx.translate(0, -bufferedImage.getHeight(null));
            op = (AffineTransformOp { }).jinit_AffineTransformOp_2(tx, AffineTransformOp_TYPE_NEAREST_NEIGHBOR);
            bufferedImage = op.filter(bufferedImage, null);
        }
        if (horizontal) {
            AffineTransform tx;
            AffineTransformOp op;
            tx = AffineTransform_getScaleInstance(-1, 1);
            tx.translate(-bufferedImage.getWidth(null), 0);
            op = (AffineTransformOp { }).jinit_AffineTransformOp_2(tx, AffineTransformOp_TYPE_NEAREST_NEIGHBOR);
            bufferedImage = op.filter(bufferedImage, null);
        }
        g.drawImage(bufferedImage, 0, 0, bufferedImage.getWidth(null), bufferedImage.getHeight(null), null);
        g.dispose();
        return newBufferedImage;
   }
   virtual BufferedImage * getImages(BufferedImage bufferedImage, bool verticle, bool horizontal)
   {
        int width;
        int height;
        int cellHeight;
        int cellWidth;
        int numberOfFramesPerOrientation;
        int numberOfFrames;
        BufferedImage * bufferedImageArray;
        int y;
        width = bufferedImage.getWidth();
        height = bufferedImage.getHeight();
        cellHeight = height;
        cellWidth = height;
        numberOfFramesPerOrientation = width / cellWidth;
        numberOfFrames = numberOfFramesPerOrientation;
        if (verticle) {
            numberOfFrames *= 2;
        }
        if (horizontal) {
            numberOfFrames *= 2;
        }
        this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("numberOfFramesPerOrientation: ")), JR_ofInt(numberOfFramesPerOrientation))), JR_ofString(JR_lit(" numberOfFrames: ")))), JR_ofInt(numberOfFrames)), this, JR_lit("getImages"));
        bufferedImageArray = ((BufferedImage *) JR_newArray(sizeof(BufferedImage), numberOfFrames));
        y = 0;
        { int index; for (index = 0; index < numberOfFramesPerOrientation; index++) {
            int x;
            x = index * cellWidth;
            bufferedImageArray[index] = bufferedImage.getSubimage(x, y, cellWidth, cellHeight);
        } }
        { int index; for (index = 0; index < numberOfFramesPerOrientation; index++) {
            bufferedImageArray[index + numberOfFramesPerOrientation] = this.getImage(bufferedImageArray[index], verticle, horizontal);
        } }
        return bufferedImageArray;
   }
};

MirrorImageUtil MirrorImageUtil_instance;

void MirrorImageUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MirrorImageUtil_instance = (MirrorImageUtil { }).jinit_MirrorImageUtil_0();
}

MirrorImageUtil MirrorImageUtil_getInstance()
{
        return (MirrorImageUtil_jclinit(), MirrorImageUtil_instance);
}


