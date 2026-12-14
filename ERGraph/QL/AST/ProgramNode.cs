using System.Collections.Generic;

namespace ERGraph.QL.AST
{
    public class ProgramNode : ASTNode
    {
        public List<ProgramStatementNode> statements = new();
    }
}