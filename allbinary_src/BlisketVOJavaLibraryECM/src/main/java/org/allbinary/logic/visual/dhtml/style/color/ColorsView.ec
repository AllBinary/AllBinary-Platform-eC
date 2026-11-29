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
// package org.allbinary.logic.visual.dhtml.style.color
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomNodeInterface"
import "CommonPhoneStrings"
import "StringMaker"
import "ModDomHelper"
import "ColorData"
import "Node"
import "Document"
import "ColorsData"

public class ColorsView : JObject
{
public:
   CommonPhoneStrings commonPhoneStrings;
   int HEXRADIX;
   int MAX;
   int delta;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }

   void jfields_ColorsView()
   {
    this.commonPhoneStrings = CommonPhoneStrings_getInstance();
    this.HEXRADIX = 16;
    this.MAX = 255;
    this.delta = 20;
   }
   ColorsView jinit_ColorsView_0()
   {
      jinit_JObject_0();
      jfields_ColorsView();
      {
      }
      return this;
   }
   virtual Node getColorNode(Document document, int redIndex, int greenIndex, int blueIndex)
   {
      ColorData jtemp1;
        StringMaker hexColorStringBuffer;
        Node colorNode;
        hexColorStringBuffer = (StringMaker { }).jinit_StringMaker_0();
        if (redIndex < this.HEXRADIX) {
            hexColorStringBuffer.append(this.commonPhoneStrings.ZERO);
        }
        hexColorStringBuffer.append(Integer_toStringRadix(redIndex, this.HEXRADIX));
        if (greenIndex < this.HEXRADIX) {
            hexColorStringBuffer.append(this.commonPhoneStrings.ZERO);
        }
        hexColorStringBuffer.append(Integer_toStringRadix(greenIndex, this.HEXRADIX));
        if (blueIndex < this.HEXRADIX) {
            hexColorStringBuffer.append(this.commonPhoneStrings.ZERO);
        }
        hexColorStringBuffer.append(Integer_toStringRadix(blueIndex, this.HEXRADIX));
        jtemp1 = ColorData_getInstance();
        colorNode = ModDomHelper_createNameValueNodes_3_DocumentStringString(document, jtemp1.NAME, hexColorStringBuffer.toString());
        return colorNode;
   }
   virtual Node toXmlNode(Document document)
   {
      ColorsData jtemp2;
      ColorData jtemp3;
      ColorData jtemp4;
      ColorData jtemp5;
        Node node;
        Node blackNode;
        Node whiteNode;
        jtemp2 = ColorsData_getInstance();
        node = ModDomHelper_createNameValueNodes_3_DocumentStringString(document, jtemp2.NAME, JR_lit("RGB Colors In Hex"));
        jtemp3 = ColorData_getInstance();
        blackNode = ModDomHelper_createNameValueNodes_3_DocumentStringString(document, jtemp3.NAME, JR_lit("000000"));
        node.appendChild(blackNode);
        { int index; for (index = 0; index < this.MAX; index += this.delta) {
            StringMaker hexColorStringBuffer;
            Node colorNode;
            hexColorStringBuffer = (StringMaker { }).jinit_StringMaker_0();
            if (index < this.HEXRADIX) {
                hexColorStringBuffer.append(this.commonPhoneStrings.ZERO);
            }
            hexColorStringBuffer.append(Integer_toStringRadix(index, this.HEXRADIX));
            if (index < this.HEXRADIX) {
                hexColorStringBuffer.append(this.commonPhoneStrings.ZERO);
            }
            hexColorStringBuffer.append(Integer_toStringRadix(index, this.HEXRADIX));
            if (index < this.HEXRADIX) {
                hexColorStringBuffer.append(this.commonPhoneStrings.ZERO);
            }
            hexColorStringBuffer.append(Integer_toStringRadix(index, this.HEXRADIX));
            jtemp4 = ColorData_getInstance();
            colorNode = ModDomHelper_createNameValueNodes_3_DocumentStringString(document, jtemp4.NAME, hexColorStringBuffer.toString());
            node.appendChild(colorNode);
        } }
        jtemp5 = ColorData_getInstance();
        whiteNode = ModDomHelper_createNameValueNodes_3_DocumentStringString(document, jtemp5.NAME, JR_lit("FFFFFF"));
        node.appendChild(whiteNode);
        { int blueIndex; for (blueIndex = this.MAX / 2; blueIndex < this.MAX; blueIndex += this.delta) {
            { int greenIndex; for (greenIndex = 0; greenIndex < this.MAX / 2; greenIndex += this.delta) {
                { int redIndex; for (redIndex = 0; redIndex < this.MAX / 2; redIndex += this.delta) {
                    node.appendChild(this.getColorNode(document, redIndex, greenIndex, blueIndex));
                } }
            } }
        } }
        { int redIndex; for (redIndex = this.MAX / 2; redIndex < this.MAX; redIndex += this.delta) {
            { int greenIndex; for (greenIndex = 0; greenIndex < this.MAX / 2; greenIndex += this.delta) {
                { int blueIndex; for (blueIndex = 0; blueIndex < this.MAX / 2; blueIndex += this.delta) {
                    node.appendChild(this.getColorNode(document, redIndex, greenIndex, blueIndex));
                } }
            } }
        } }
        { int greenIndex; for (greenIndex = this.MAX / 2; greenIndex < this.MAX; greenIndex += this.delta) {
            { int redIndex; for (redIndex = 0; redIndex < this.MAX / 2; redIndex += this.delta) {
                { int blueIndex; for (blueIndex = 0; blueIndex < this.MAX / 2; blueIndex += this.delta) {
                    node.appendChild(this.getColorNode(document, redIndex, greenIndex, blueIndex));
                } }
            } }
        } }
        { int greenIndex; for (greenIndex = 0; greenIndex < this.MAX; greenIndex += 2 * this.delta) {
            { int redIndex; for (redIndex = 0; redIndex < this.MAX; redIndex += 2 * this.delta) {
                { int blueIndex; for (blueIndex = 0; blueIndex < this.MAX; blueIndex += 2 * this.delta) {
                    node.appendChild(this.getColorNode(document, redIndex, greenIndex, blueIndex));
                } }
            } }
        } }
        return node;
   }
};


void ColorsView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


