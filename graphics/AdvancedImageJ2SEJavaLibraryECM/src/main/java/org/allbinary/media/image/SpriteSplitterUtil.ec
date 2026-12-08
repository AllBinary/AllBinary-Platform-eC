/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
import "CommonSeps"
import "CommonStrings"
import "BufferedImage"
import "ImageUtil"
import "StringMaker"
import "ImageUnifierProperties"
import "ImageUnifierCell"
import "ImageUnifierUtil"
import "ImageProcessorInput"
import "ImageProcessedVisitor"

public class SpriteSplitterUtil : JObject
{
public:
   LogUtil logUtil;
   CommonSeps commonSeps;
   CommonStrings commonStrings;
   JString * ANIMATIONS_LABELS;
   JString DIRECTIONAL_ANIMATIONS;
   JString HORIZONTAL_ANIMATIONS;
   JString HORIZONTAL_SPRITE;
   JString * ROW_NAME;
   JString _ROW_;

   void jfields_SpriteSplitterUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonSeps = CommonSeps_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.ANIMATIONS_LABELS = ((JString *) JR_arrayOfRef(6, JR_lit("Row Total:"), JR_lit("Column Total:"), JR_lit("Column Total:"), JR_lit("Row Total:"), JR_lit("Column Total:"), JR_lit("Row Total:")));
    this.DIRECTIONAL_ANIMATIONS = JR_lit("Directional DLRU");
    this.HORIZONTAL_ANIMATIONS = JR_lit("Horizontal Animations");
    this.HORIZONTAL_SPRITE = JR_lit("Horizontal A=R=Y F=C=X");
    this.ROW_NAME = ((JString *) JR_arrayOfRef(4, JR_lit("idle"), JR_lit("walk"), JR_lit("attack"), JR_lit("defeat")));
    this._ROW_ = JR_lit("_row");
   }

   SpriteSplitterUtil jinit_SpriteSplitterUtil_0()
   {
      jinit_JObject_0();
      jfields_SpriteSplitterUtil();
      return this;
   }
   virtual void process(ImageProcessorInput imageProcessorInput, int totalFrames, int totalAnimations, int widthReduction, int heightReduction, int increaseWidth, int increaseHeight, JString spriteType, JObject visitor)
   {
      ImageUtil jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      ImageUnifierUtil jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
      StringMaker jtemp17;
      StringMaker jtemp18;
      StringMaker jtemp19;
      StringMaker jtemp20;
      ImageUnifierUtil jtemp21;
        BufferedImage bufferedImage;
        BufferedImage * * generatedBufferedImageArray;
        BufferedImage * bufferedImageArray;
        bufferedImage = null;
        generatedBufferedImageArray = null;
        bufferedImageArray = imageProcessorInput.getBufferedImageArray();
        { int index; for (index = 0; index < JR_len(bufferedImageArray); index++) {
            bufferedImage = bufferedImageArray[index];
            this.logUtil.putF(spriteType, this, this.commonStrings.RUN);
            if (spriteType == this.HORIZONTAL_SPRITE) {
                int cellHeight;
                int cellWidth;
                int columns;
                int rows;
                ImageUtil imageUtil;
                JString nameEnding;
                int x;
                int y;
                ImageUnifierProperties imageUnifierProperties;
                ImageUnifierCell imageUnifierCell;
                cellHeight = bufferedImage.getHeight() / totalAnimations;
                cellWidth = bufferedImage.getWidth() / totalFrames;
                columns = totalFrames;
                rows = totalAnimations;
                generatedBufferedImageArray = ((BufferedImage * *) JR_newArray2(sizeof(BufferedImage), 2, rows, columns));
                this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Processing Individual Cells columns: ")), JR_ofInt(columns))), JR_ofString(JR_lit(" rows: ")))), JR_ofInt(rows)), this, this.commonStrings.RUN);
                this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Processing Individual Cells cellHeight: ")), JR_ofInt(cellHeight))), JR_ofString(JR_lit(" cellWidth: ")))), JR_ofInt(cellWidth)), this, this.commonStrings.RUN);
                imageUtil = ImageUtil_getInstance();
                nameEnding = null;
                x = 0;
                y = 0;
                { int index2; for (index2 = 0; index2 < rows; index2++) {
                    y = cellHeight * index2;
                    { int index3; for (index3 = 0; index3 < columns; index3++) {
                        x = cellWidth * index3;
                        generatedBufferedImageArray[index2][index3] = bufferedImage.getSubimage(x + widthReduction, y + heightReduction, cellWidth - (widthReduction * 2), cellHeight - (heightReduction * 2));
                        if (increaseWidth != 0 || increaseHeight != 0) {
                            generatedBufferedImageArray[index2][index3] = imageUtil.createBufferedImageAllowTranslate(generatedBufferedImageArray[index2][index3], cellWidth + increaseWidth, cellHeight + increaseHeight, false, true);
                        }
                        jtemp15 = (StringMaker { }).jinit_StringMaker_0();
                        jtemp14 = jtemp15.appendint(index2);
                        jtemp13 = jtemp14.append(this.commonSeps.UNDERSCORE);
                        jtemp12 = jtemp13.appendint(index3);
                        nameEnding = jtemp12.toString();
                        ((void (*)(void *, void *, void *, int))JR_method(visitor, "visit"))(visitor, generatedBufferedImageArray[index2][index3], nameEnding, index);
                    } }
                } }
                this.logUtil.putF(JR_lit("Processing Rows from Cells"), this, this.commonStrings.RUN);
                imageUnifierProperties = (ImageUnifierProperties { }).jinit_ImageUnifierProperties_0();
                imageUnifierProperties.setRows(Integer_valueOf(1));
                imageUnifierProperties.setColumns(Integer_valueOf(columns));
                imageUnifierCell = (ImageUnifierCell { }).jinit_ImageUnifierCell_2(Integer_valueOf(cellWidth - (2 * widthReduction)), Integer_valueOf(cellHeight - (2 * heightReduction)));
                imageUnifierProperties.setImageUnifierCell(imageUnifierCell);
                { int index2; for (index2 = 0; index2 < rows; index2++) {
                    BufferedImage * tempBufferedImageArray;
                    BufferedImage generatedBufferedImage;
                    y = cellHeight * index2;
                    tempBufferedImageArray = ((BufferedImage *) JR_newArray(sizeof(BufferedImage), columns));
                    { int index3; for (index3 = 0; index3 < columns; index3++) {
                        tempBufferedImageArray[index3] = generatedBufferedImageArray[index2][index3];
                        jtemp20 = (StringMaker { }).jinit_StringMaker_0();
                        jtemp19 = jtemp20.appendint(index2);
                        jtemp18 = jtemp19.append(this.commonSeps.UNDERSCORE);
                        jtemp17 = jtemp18.appendint(1);
                        jtemp16 = jtemp17.append(this._ROW_);
                        nameEnding = jtemp16.toString();
                    } }
                    jtemp21 = ImageUnifierUtil_getInstance();
                    generatedBufferedImage = jtemp21.getImage((void *)(tempBufferedImageArray), imageUnifierProperties);
                    ((void (*)(void *, void *, void *, int))JR_method(visitor, "visit"))(visitor, generatedBufferedImage, nameEnding, index);
                } }
            } else if (spriteType == this.HORIZONTAL_ANIMATIONS) {
            } else if (spriteType == this.DIRECTIONAL_ANIMATIONS) {
                int totalFrames2;
                int cellHeight;
                int cellWidth;
                int columns;
                int rows;
                JString nameEnding;
                int x;
                int y;
                ImageUnifierProperties imageUnifierProperties;
                ImageUnifierCell imageUnifierCell;
                totalFrames2 = 4;
                cellHeight = bufferedImage.getHeight() / totalFrames2;
                cellWidth = bufferedImage.getWidth() / totalAnimations;
                columns = totalAnimations;
                rows = totalFrames2;
                generatedBufferedImageArray = ((BufferedImage * *) JR_newArray2(sizeof(BufferedImage), 2, rows, columns));
                this.logUtil.putF(JR_lit("Processing Individual Cells for each Direction"), this, this.commonStrings.RUN);
                nameEnding = null;
                x = 0;
                y = 0;
                { int index2; for (index2 = 0; index2 < rows; index2++) {
                    y = cellHeight * index2;
                    { int index3; for (index3 = 0; index3 < columns; index3++) {
                        x = cellWidth * index3;
                        generatedBufferedImageArray[index2][index3] = bufferedImage.getSubimage(x + widthReduction, y + heightReduction, cellWidth - (widthReduction * 2), cellHeight - (heightReduction * 2));
                        if (increaseWidth != 0 || increaseHeight != 0) {
                            jtemp1 = ImageUtil_getInstance();
                            generatedBufferedImageArray[index2][index3] = jtemp1.createBufferedImageAllowTranslate(generatedBufferedImageArray[index2][index3], cellWidth + increaseWidth, cellHeight + increaseHeight, false, true);
                        }
                        jtemp5 = (StringMaker { }).jinit_StringMaker_0();
                        jtemp4 = jtemp5.append(this.commonStrings.DIRECTION_NAME[index2]);
                        jtemp3 = jtemp4.append(this.commonSeps.UNDERSCORE);
                        jtemp2 = jtemp3.appendint(index3);
                        nameEnding = jtemp2.toString();
                        ((void (*)(void *, void *, void *, int))JR_method(visitor, "visit"))(visitor, generatedBufferedImageArray[index2][index3], nameEnding, index);
                    } }
                } }
                imageUnifierProperties = (ImageUnifierProperties { }).jinit_ImageUnifierProperties_0();
                imageUnifierProperties.setRows(Integer_valueOf(1));
                imageUnifierProperties.setColumns(Integer_valueOf(columns));
                imageUnifierCell = (ImageUnifierCell { }).jinit_ImageUnifierCell_2(Integer_valueOf(cellWidth - (2 * widthReduction)) + increaseWidth, Integer_valueOf(cellHeight - (2 * heightReduction) + increaseHeight));
                imageUnifierProperties.setImageUnifierCell(imageUnifierCell);
                this.logUtil.putF(JR_lit("Processing Rows from Cells for each Direction"), this, this.commonStrings.RUN);
                { int index2; for (index2 = 0; index2 < rows; index2++) {
                    BufferedImage * tempBufferedImageArray;
                    BufferedImage generatedBufferedImage;
                    y = cellHeight * index2;
                    tempBufferedImageArray = ((BufferedImage *) JR_newArray(sizeof(BufferedImage), columns));
                    { int index3; for (index3 = 0; index3 < columns; index3++) {
                        tempBufferedImageArray[index3] = generatedBufferedImageArray[index2][index3];
                        jtemp10 = (StringMaker { }).jinit_StringMaker_0();
                        jtemp9 = jtemp10.append(this.commonStrings.DIRECTION_NAME[index2]);
                        jtemp8 = jtemp9.append(this.commonSeps.UNDERSCORE);
                        jtemp7 = jtemp8.appendint(1);
                        jtemp6 = jtemp7.append(this._ROW_);
                        nameEnding = jtemp6.toString();
                    } }
                    jtemp11 = ImageUnifierUtil_getInstance();
                    generatedBufferedImage = jtemp11.getImage((void *)(tempBufferedImageArray), imageUnifierProperties);
                    ((void (*)(void *, void *, void *, int))JR_method(visitor, "visit"))(visitor, generatedBufferedImage, nameEnding, index);
                } }
            }
        } }
   }
};

SpriteSplitterUtil SpriteSplitterUtil_instance;

void SpriteSplitterUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SpriteSplitterUtil_instance = (SpriteSplitterUtil { }).jinit_SpriteSplitterUtil_0();
}

SpriteSplitterUtil SpriteSplitterUtil_getInstance()
{
        return (SpriteSplitterUtil_jclinit(), SpriteSplitterUtil_instance);
}


