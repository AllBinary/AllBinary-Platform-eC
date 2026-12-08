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
// package org.allbinary.graphics.j2me.workarea.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GraphicsStrings"
import "HashMap"
import "IntegerDimension"
import "Grid"
import "PointFactory"
import "StdUtil"
import "DomHelper"
import "Node"
import "BasicArrayList"
import "GraphicItemFactory"
import "CanvasJPanel"
import "WorkAreaJPanel"
import "Document"
import "GPoint"
import "VectorCenterGenerator"
import "GraphicItemInterface"
import "LinesGraphicItem"

public class CanvasDom : JObject
{
public:
   GraphicsStrings graphicsStrings;
   HashMap graphicItemHashMap;
   double angle;
   IntegerDimension dimension;
   Grid grid;

   void jfields_CanvasDom()
   {
    this.graphicsStrings = GraphicsStrings_getInstance();
   }
   CanvasDom jinit_CanvasDom_1_Node(Node canvasNode)
   {
      PointFactory jtemp1;
      StdUtil jtemp2;
      DomHelper jtemp3;
      Double jtemp4;
      DomHelper jtemp5;
      DomHelper jtemp6;
      Integer jtemp7;
      DomHelper jtemp8;
      Integer jtemp9;
      DomHelper jtemp10;
      Integer jtemp11;
      DomHelper jtemp12;
      DomHelper jtemp13;
      DomHelper jtemp14;
      Integer jtemp15;
      DomHelper jtemp16;
      Integer jtemp17;
      DomHelper jtemp18;
      Boolean jtemp19;
      DomHelper jtemp20;
      Boolean jtemp21;
      DomHelper jtemp22;
      GraphicItemFactory jtemp23;
      jinit_JObject_0();
      jfields_CanvasDom();
      {
        JString name;
        this.grid = (Grid { }).jinit_Grid_0();
        jtemp1 = PointFactory_getInstance();
        this.grid.grid = jtemp1.createXY(0, 0);
        this.dimension = (IntegerDimension { }).jinit_IntegerDimension_2(0, 0);
        name = canvasNode.getNodeName();
        if (name.compareTo((CanvasDom_jclinit(), CanvasDom_FRAME)) == 0) {
            Node angleNode;
            Node angleTextNode;
            double angle;
            Node sizeNode;
            Node xNode;
            Node xTextNode;
            int x;
            Node yNode;
            Node yTextNode;
            int y;
            Node zoomNode;
            Node zoomTextNode;
            Node gridNode;
            Node gridSizeNode;
            Node gridXNode;
            Node gridXTextNode;
            int gridX;
            Node gridYNode;
            Node gridYTextNode;
            int gridY;
            Node enableNode;
            Node enableTextNode;
            Node possibleNode;
            Node possibleTextNode;
            BasicArrayList graphicItemNodeList;
            jtemp2 = StdUtil_getInstance();
            this.graphicItemHashMap = jtemp2.createHashMap();
            jtemp3 = DomHelper_getInstance();
            angleNode = jtemp3.searchNodeList_2_StringNodeList((CanvasDom_jclinit(), CanvasDom_ROTATE), canvasNode.getChildNodes());
            angleTextNode = angleNode.getFirstChild();
            jtemp4 = (Double { }).jinit_Double_1(angleTextNode.getNodeValue());
            angle = jtemp4.doubleValue();
            this.setAngle(angle);
            jtemp5 = DomHelper_getInstance();
            sizeNode = jtemp5.searchNodeList_2_StringNodeList((CanvasDom_jclinit(), CanvasDom_SIZE), canvasNode.getChildNodes());
            jtemp6 = DomHelper_getInstance();
            xNode = jtemp6.searchNodeList_2_StringNodeList((CanvasDom_jclinit(), CanvasDom_X), sizeNode.getChildNodes());
            xTextNode = xNode.getFirstChild();
            jtemp7 = (Integer { }).jinit_Integer_1(xTextNode.getNodeValue());
            x = jtemp7.intValue();
            jtemp8 = DomHelper_getInstance();
            yNode = jtemp8.searchNodeList_2_StringNodeList((CanvasDom_jclinit(), CanvasDom_Y), sizeNode.getChildNodes());
            yTextNode = yNode.getFirstChild();
            jtemp9 = (Integer { }).jinit_Integer_1(yTextNode.getNodeValue());
            y = jtemp9.intValue();
            this.setWorkArea(x, y);
            jtemp10 = DomHelper_getInstance();
            zoomNode = jtemp10.searchNodeList_2_StringNodeList((CanvasDom_jclinit(), CanvasDom_ZOOM), canvasNode.getChildNodes());
            zoomTextNode = zoomNode.getFirstChild();
            jtemp11 = (Integer { }).jinit_Integer_1(zoomTextNode.getNodeValue());
            this.grid.setZoom(jtemp11.intValue());
            jtemp12 = DomHelper_getInstance();
            gridNode = jtemp12.searchNodeList_2_StringNodeList((CanvasDom_jclinit(), CanvasDom_GRID), canvasNode.getChildNodes());
            jtemp13 = DomHelper_getInstance();
            gridSizeNode = jtemp13.searchNodeList_2_StringNodeList((CanvasDom_jclinit(), CanvasDom_SIZE), gridNode.getChildNodes());
            jtemp14 = DomHelper_getInstance();
            gridXNode = jtemp14.searchNodeList_2_StringNodeList((CanvasDom_jclinit(), CanvasDom_X), gridSizeNode.getChildNodes());
            gridXTextNode = gridXNode.getFirstChild();
            jtemp15 = (Integer { }).jinit_Integer_1(gridXTextNode.getNodeValue());
            gridX = jtemp15.intValue();
            jtemp16 = DomHelper_getInstance();
            gridYNode = jtemp16.searchNodeList_2_StringNodeList((CanvasDom_jclinit(), CanvasDom_Y), gridSizeNode.getChildNodes());
            gridYTextNode = gridYNode.getFirstChild();
            jtemp17 = (Integer { }).jinit_Integer_1(gridYTextNode.getNodeValue());
            gridY = jtemp17.intValue();
            this.setGrid(gridX, gridY);
            jtemp18 = DomHelper_getInstance();
            enableNode = jtemp18.searchNodeList_2_StringNodeList((CanvasDom_jclinit(), CanvasDom_ENABLED), gridNode.getChildNodes());
            enableTextNode = enableNode.getFirstChild();
            jtemp19 = (Boolean { }).jinit_Boolean_1(enableTextNode.getNodeValue());
            this.grid.showGrid(jtemp19.booleanValue());
            jtemp20 = DomHelper_getInstance();
            possibleNode = jtemp20.searchNodeList_2_StringNodeList((CanvasDom_jclinit(), CanvasDom_POSSIBLE), gridNode.getChildNodes());
            possibleTextNode = possibleNode.getFirstChild();
            jtemp21 = (Boolean { }).jinit_Boolean_1(possibleTextNode.getNodeValue());
            this.grid.isGridPossible = jtemp21.booleanValue();
            jtemp22 = DomHelper_getInstance();
            graphicItemNodeList = jtemp22.getChildrenWithoutTextNodes((CanvasDom_jclinit(), CanvasDom_GRAPHICITEMS), canvasNode.getChildNodes());
            if (graphicItemNodeList != null) {
                jtemp23 = GraphicItemFactory_getInstance();
                this.graphicItemHashMap = jtemp23.getInstance1(graphicItemNodeList);
            }
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Frame Element Not Found but Found: ")), JR_ofString(name))));
        }
      }
      return this;
   }
   CanvasDom jinit_CanvasDom_1_CanvasJPanel(CanvasJPanel canvasJPanel)
   {
      jinit_JObject_0();
      jfields_CanvasDom();
      {
        this.angle = canvasJPanel.getAngle();
        this.graphicItemHashMap = canvasJPanel.getGraphicItemHashMap();
        this.dimension = canvasJPanel.getCanvasDimension();
        this.grid = (Grid { }).jinit_Grid_1(canvasJPanel.getGrid());
        this.angle = canvasJPanel.getAngle();
      }
      return this;
   }
   virtual double getAngle()
   {
        return this.angle;
   }
   virtual HashMap getGraphicItemHashMap()
   {
        return this.graphicItemHashMap;
   }
   virtual void setAngle(double angle)
   {
        this.angle = angle;
   }
   virtual void setWorkArea(int x, int y)
   {
        this.setDimension((IntegerDimension { }).jinit_IntegerDimension_2(x, y));
   }
   virtual void setGrid(int gridX, int gridY)
   {
      PointFactory jtemp24;
        jtemp24 = PointFactory_getInstance();
        this.grid.grid = jtemp24.createXY(gridX, gridY);
   }
   Node getPointNode(GPoint point, JString pointName)
   {
        Document document;
        Node pointNode;
        Node xNode;
        Node xTextNode;
        Node yNode;
        Node yTextNode;
        document = WorkAreaJPanel_getDocument();
        pointNode = ((Node)(document.createElement(pointName)));
        xNode = ((Node)(document.createElement((CanvasDom_jclinit(), CanvasDom_X))));
        xTextNode = ((Node)(document.createTextNode(JR_ofInt(point.getX()))));
        xNode.appendChild(xTextNode);
        yNode = ((Node)(document.createElement((CanvasDom_jclinit(), CanvasDom_Y))));
        yTextNode = ((Node)(document.createTextNode(JR_ofInt(point.getY()))));
        yNode.appendChild(yTextNode);
        pointNode.appendChild(xNode);
        pointNode.appendChild(yNode);
        return pointNode;
   }
   virtual Node toDom()
   {
      Double jtemp25;
      PointFactory jtemp26;
      IntegerDimension jtemp27;
      IntegerDimension jtemp28;
      Integer jtemp29;
      Grid jtemp30;
      Grid jtemp31;
      Boolean jtemp32;
      Grid jtemp33;
      Boolean jtemp34;
      Grid jtemp35;
      HashMap jtemp37;
        Document document;
        Node frameNode;
        Node angleNode;
        Node angleTextNode;
        Node sizeNode;
        Node zoomNode;
        Node zoomTextNode;
        Node gridNode;
        Node gridSizeNode;
        Node enableNode;
        Node enableTextNode;
        Node possibleNode;
        Node possibleTextNode;
        Node realSizeNode;
        VectorCenterGenerator vectorCenterGenerator;
        Node widthNode;
        Node widthTextNode;
        Node heightNode;
        Node heightTextNode;
        Node graphicItemNode;
        JObject * graphicItemArray;
        int size;
        document = WorkAreaJPanel_getDocument();
        frameNode = ((Node)(document.createElement((CanvasDom_jclinit(), CanvasDom_FRAME))));
        angleNode = ((Node)(document.createElement((CanvasDom_jclinit(), CanvasDom_ROTATE))));
        jtemp25 = (Double { }).jinit_Double_1(this.getAngle());
        angleTextNode = ((Node)(document.createTextNode(jtemp25.toString())));
        angleNode.appendChild(angleTextNode);
        jtemp27 = this.getDimension();
        jtemp28 = this.getDimension();
        jtemp26 = PointFactory_getInstance();
        sizeNode = ((Node)(this.getPointNode(jtemp26.createXY(jtemp27.getWidth(), jtemp28.getHeight()), (CanvasDom_jclinit(), CanvasDom_SIZE))));
        zoomNode = ((Node)(document.createElement((CanvasDom_jclinit(), CanvasDom_ZOOM))));
        jtemp30 = this.getGrid();
        jtemp29 = (Integer { }).jinit_Integer_1(jtemp30.getZoom());
        zoomTextNode = ((Node)(document.createTextNode(jtemp29.toString())));
        zoomNode.appendChild(zoomTextNode);
        gridNode = ((Node)(document.createElement((CanvasDom_jclinit(), CanvasDom_GRID))));
        jtemp31 = this.getGrid();
        gridSizeNode = ((Node)(this.getPointNode(jtemp31.grid, (CanvasDom_jclinit(), CanvasDom_SIZE))));
        gridNode.appendChild(gridSizeNode);
        enableNode = ((Node)(document.createElement((CanvasDom_jclinit(), CanvasDom_ENABLED))));
        jtemp33 = this.getGrid();
        jtemp32 = (Boolean { }).jinit_Boolean_1(jtemp33.isGridOn());
        enableTextNode = ((Node)(document.createTextNode(jtemp32.toString())));
        enableNode.appendChild(enableTextNode);
        gridNode.appendChild(enableNode);
        possibleNode = ((Node)(document.createElement((CanvasDom_jclinit(), CanvasDom_POSSIBLE))));
        jtemp35 = this.getGrid();
        jtemp34 = (Boolean { }).jinit_Boolean_1(jtemp35.isGridPossible());
        possibleTextNode = ((Node)(document.createTextNode(jtemp34.toString())));
        possibleNode.appendChild(possibleTextNode);
        gridNode.appendChild(possibleNode);
        realSizeNode = ((Node)(document.createElement((CanvasDom_jclinit(), CanvasDom_REAL_SIZE))));
        vectorCenterGenerator = (VectorCenterGenerator { }).jinit_VectorCenterGenerator_0();
        vectorCenterGenerator.calculate(this.getGraphicItemHashMap());
        widthNode = ((Node)(document.createElement(this.graphicsStrings.WIDTH)));
        widthTextNode = ((Node)(document.createTextNode(JR_ofInt(vectorCenterGenerator.getWidth()))));
        widthNode.appendChild(widthTextNode);
        realSizeNode.appendChild(widthNode);
        heightNode = ((Node)(document.createElement(this.graphicsStrings.HEIGHT)));
        heightTextNode = ((Node)(document.createTextNode(JR_ofInt(vectorCenterGenerator.getHeight()))));
        heightNode.appendChild(heightTextNode);
        realSizeNode.appendChild(heightNode);
        frameNode.appendChild(angleNode);
        frameNode.appendChild(sizeNode);
        frameNode.appendChild(zoomNode);
        frameNode.appendChild(gridNode);
        frameNode.appendChild(realSizeNode);
        graphicItemNode = ((Node)(document.createElement((CanvasDom_jclinit(), CanvasDom_GRAPHICITEMS))));
        jtemp37 = this.getGraphicItemHashMap();
        
        graphicItemArray = ((JObject *)((void * (*)(void *))JR_method(jtemp37.keySet(), "toArray"))(jtemp37.keySet()));
        size = JR_len(graphicItemArray);
        { int index; for (index = 0; index < size; index++) {
            JObject item;
            item = ((JObject)(this.graphicItemHashMap.get_(graphicItemArray[index])));
            if (((JString)((void * (*)(void *))JR_method(item, "getName"))(item)) == LinesGraphicItem_getStaticName()) {
                if (((bool (*)(void *))JR_method(item, "isValid"))(item)) {
                    graphicItemNode.appendChild(((Node)((void * (*)(void *, void *))JR_method(item, "toDom"))(item, this)));
                }
            }
        } }
        frameNode.appendChild(graphicItemNode);
        return frameNode;
   }
   virtual IntegerDimension getDimension()
   {
        return this.dimension;
   }
   virtual void setDimension(IntegerDimension dimension)
   {
        this.dimension = dimension;
   }
   virtual Grid getGrid()
   {
        return this.grid;
   }
};

JString CanvasDom_FRAME;
JString CanvasDom_ROTATE;
JString CanvasDom_SIZE;
JString CanvasDom_X;
JString CanvasDom_Y;
JString CanvasDom_ZOOM;
JString CanvasDom_GRID;
JString CanvasDom_ENABLED;
JString CanvasDom_POSSIBLE;
JString CanvasDom_GRAPHICITEMS;
JString CanvasDom_REAL_SIZE;

void CanvasDom_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CanvasDom_FRAME = JR_lit("frame");
   
   CanvasDom_ROTATE = JR_lit("rotate");
   
   CanvasDom_SIZE = JR_lit("size");
   
   CanvasDom_X = JR_lit("X");
   
   CanvasDom_Y = JR_lit("Y");
   
   CanvasDom_ZOOM = JR_lit("zoom");
   
   CanvasDom_GRID = JR_lit("grid");
   
   CanvasDom_ENABLED = JR_lit("enabled");
   
   CanvasDom_POSSIBLE = JR_lit("possible");
   
   CanvasDom_GRAPHICITEMS = JR_lit("graphicItems");
   
   CanvasDom_REAL_SIZE = JR_lit("realSize");
}


