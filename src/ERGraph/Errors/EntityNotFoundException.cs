namespace ERGraph.Errors
{
    /// <summary>
    /// Error thrown when an entity is not found in the database.
    /// </summary>
    public class EntityNotFoundException : ERGraphException
    {
        /// <summary>
        /// Creates a new <see cref="EntityNotFoundException"/> with no message.
        /// </summary>
        public EntityNotFoundException()
        {

        }

        /// <summary>
        /// Creates a new <see cref="EntityNotFoundException"/> with the given message.
        /// </summary>
        /// <param name="message">A description of the missing entity.</param>
        public EntityNotFoundException(string? message) : base(message)
        {

        }
    }
}