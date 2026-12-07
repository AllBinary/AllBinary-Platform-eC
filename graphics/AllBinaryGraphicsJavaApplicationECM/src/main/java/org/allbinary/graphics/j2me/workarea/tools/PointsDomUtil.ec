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
// package org.allbinary.graphics.j2me.workarea.tools
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PointsUtil"
import "PointFactory"
import "BasicArrayList"
import "WorkAreaJPanel"
import "Document"
import "Node"
import "GPoint"
import "CanvasDom"
import "PositionStrings"

public class PointsDomUtil : JObject
{
public:
   JString LINES;
   JString POINTONE;
   JString POINTTWO;
   JString ROTATEDPOINTONE;
   JString ROTATEDPOINTTWO;
   JString LINE;

   void jfields_PointsDomUtil()
   {
    this.LINES = JR_lit("lines");
    this.POINTONE = JR_lit("pointOne");
    this.POINTTWO = JR_lit("pointTwo");
    this.ROTATEDPOINTONE = JR_lit("rotatedPointOne");
    this.ROTATEDPOINTTWO = JR_lit("rotatedPointTwo");
    this.LINE = JR_lit("line");
   }

   PointsDomUtil jinit_PointsDomUtil_0()
   {
      jinit_JObject_0();
      jfields_PointsDomUtil();
      return this;
   }
   virtual Node toDom(CanvasDom canvasDom, BasicArrayList pointVector)
   {
      PointsUtil jtemp1;
      PointFactory jtemp2;
      IntegerDimension jtemp3;
      IntegerDimension jtemp4;
        BasicArrayList tempPointVector;
        Document document;
        Node linesNode;
        int size2;
        int size;
        GPoint firstPoint;
        GPoint rotatedFirstPoint;
        int index;
        jtemp3 = canvasDom.getDimension();
        jtemp4 = canvasDom.getDimension();
        jtemp2 = PointFactory_getInstance();
        jtemp1 = PointsUtil_getInstance();
        tempPointVector = jtemp1.doTransforms(pointVector, (Double { }).jinit_Double_1(canvasDom.getAngle()), jtemp2.createXY(jtemp3.getWidth(), jtemp4.getHeight()));
        document = WorkAreaJPanel_getDocument();
        linesNode = ((Node)(document.createElement(this.LINES)));
        size2 = tempPointVector.size();
        size = pointVector.size();
        firstPoint = null;
        rotatedFirstPoint = null;
        index = 0;
        if (index < size && index < size2) {
            rotatedFirstPoint = ((GPoint)(tempPointVector.get_(index)));
            firstPoint = ((GPoint)(pointVector.get_(index)));
            index++;
        }
        while (index < size && index < size2) {
            Node lineNode;
            GPoint rotatedSecondPoint;
            GPoint secondPoint;
            Node pointOneNode;
            Node pointTwoNode;
            Node rotatedPointOneNode;
            Node rotatedPointTwoNode;
            lineNode = ((Node)(document.createElement(this.LINE)));
            rotatedSecondPoint = ((GPoint)(tempPointVector.get_(index)));
            secondPoint = ((GPoint)(pointVector.get_(index)));
            pointOneNode = this.getPointNode(firstPoint, this.POINTONE);
            pointTwoNode = this.getPointNode(secondPoint, this.POINTTWO);
            rotatedPointOneNode = this.getPointNode(rotatedFirstPoint, this.ROTATEDPOINTONE);
            rotatedPointTwoNode = this.getPointNode(rotatedSecondPoint, this.ROTATEDPOINTTWO);
            lineNode.appendChild(pointOneNode);
            lineNode.appendChild(pointTwoNode);
            lineNode.appendChild(rotatedPointOneNode);
            lineNode.appendChild(rotatedPointTwoNode);
            firstPoint = secondPoint;
            rotatedFirstPoint = rotatedSecondPoint;
            linesNode.appendChild(lineNode);
            index++;
        }
        return linesNode;
   }
   Node getPointNode(GPoint point, JString pointName)
   {
      PositionStrings jtemp5;
      PositionStrings jtemp6;
        Document document;
        Node pointNode;
        Node xNode;
        Node xTextNode;
        Node yNode;
        Node yTextNode;
        document = WorkAreaJPanel_getDocument();
        pointNode = ((Node)(document.createElement(pointName)));
        jtemp5 = PositionStrings_getInstance();
        xNode = ((Node)(document.createElement(jtemp5.X)));
        xTextNode = ((Node)(document.createTextNode(JR_ofInt(point.getX()))));
        xNode.appendChild(xTextNode);
        jtemp6 = PositionStrings_getInstance();
        yNode = ((Node)(document.createElement(jtemp6.Y)));
        yTextNode = ((Node)(document.createTextNode(JR_ofInt(point.getY()))));
        yNode.appendChild(yTextNode);
        pointNode.appendChild(xNode);
        pointNode.appendChild(yNode);
        return pointNode;
   }
};

PointsDomUtil PointsDomUtil_instance;

void PointsDomUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PointsDomUtil_instance = (PointsDomUtil { }).jinit_PointsDomUtil_0();
}

PointsDomUtil PointsDomUtil_getInstance()
{
        return (PointsDomUtil_jclinit(), PointsDomUtil_instance);
}


